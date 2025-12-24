  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/domain/use_case/search_listings_use_case.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/explore_arg_model.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/filter_options.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'dart:ui' as ui;

class ExploreViewModel extends ViewModel {
  final ExploreArgModel? args;
  final void Function(Listing)? onParkingMarkerTapped;
  late final SearchListingsUseCase _searchListingUseCase =
      inject<SearchListingsUseCase>();
  BitmapDescriptor? _parkingMarkerIcon;
  BitmapDescriptor? _currentLocationMarkerIcon;

  final searchController = TextEditingController();
  GoogleMapController? mapController;

  late final MutableListState<Listing> _parkings = createMutableListState(
    initialValue: [],
  );
  late final MutableSetState<Marker> _markers = createMutableSetState(
    initialValue: {},
  );

  late final CommandState<void> searchListingsCommand =
      createCommandState<void>(action: _searchListings);

  DataState<Set<Marker>> get markers => _markers;

  // Position? _currentPosition;

  ExploreViewModel(this.args, {this.onParkingMarkerTapped}) {
    _init();
  }

  void _init() async {
    await _loadMarkerIcons();
    // Get current position and center map immediately
    // Load parkings asynchronously in the background
    // _searchListingsAsync();
  }

  Future<void> _loadMarkerIcons() async {
    try {
      // Load parking marker icon
      _parkingMarkerIcon = await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(32, 32)),
        'assets/images/marker.png',
      );
    } catch (e) {
      Log.error('Error loading parking marker icon: $e');
      // Fallback to default marker with blue color
      _parkingMarkerIcon = BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueBlue,
      );
    }

    // Create custom current location marker to match your design
    _currentLocationMarkerIcon = await _createCustomCurrentLocationMarker();
  }

  Future<BitmapDescriptor> _createCustomCurrentLocationMarker() async {
    try {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Same size as parking marker (32x32)
      const size = 32.0;
      const center = Offset(size / 2, size / 2);

      // Outer circle (light blue/white border)
      final outerPaint =
          Paint()
            ..color = const Color(0xFFB3D9FF).withValues(
              alpha: 0.8,
            ) // Light blue with transparency
            ..style = PaintingStyle.fill;
      canvas.drawCircle(center, size / 2, outerPaint);

      // Inner circle (blue dot)
      final innerPaint =
          Paint()
            ..color = const Color(0xFF1976D2) // Material blue
            ..style = PaintingStyle.fill;
      canvas.drawCircle(center, size / 3, innerPaint);

      // White border between outer and inner circle
      final borderPaint =
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0;
      canvas.drawCircle(center, size / 3, borderPaint);

      final picture = recorder.endRecording();
      final img = await picture.toImage(size.toInt(), size.toInt());
      final bytes = await img.toByteData(format: ui.ImageByteFormat.png);

      return BitmapDescriptor.bytes(bytes!.buffer.asUint8List());
    } catch (e) {
      Log.error('Error creating custom current location marker: $e');
      // Fallback to default marker
      return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure);
    }
  }

  Future<void> _searchListings() async {
    final userLocation = args?.userLocation;
    final bookingTime = args?.bookingTime;


    await Future.delayed(const Duration(seconds: 5));

    if (userLocation == null) {
      Log.error('User location is not available for search');
      return;
    }

    final params = SearchListingsParams(
      page: 1,
      size: 20,
      sortBy: SearchQueryParam.sortByCreatedAt,
      sortOrder: SearchQueryParam.sortOrderAsc,
      latitude: userLocation.lat,
      longitude: userLocation.lng,
      startDatetime: bookingTime?.startDateTime?.toUtc().toIso8601String(),
      endDatetime: bookingTime?.endDateTime?.toUtc().toIso8601String(),
      category: ListingCategory.nearby,
    );

    try {
      final listings = await _searchListingUseCase.execute(params);
      _allListings = listings; // Store all listings for local search
      _parkings.value = listings;
      _updateMarkersFromListings(listings);
      _centerMapOnParkingCluster(listings);
    } catch (e) {
      Log.error('Error searching listings: $e');
    }
  }

  void _updateMarkersFromListings(List<Listing> listings) {
    final newMarkers = {...markers.value};
    // remove all markers except current location
    newMarkers.removeWhere(
      (marker) => marker.markerId.value != 'current_location',
    );

    // Add parking markers
    for (final listing in listings) {
      newMarkers.add(
        Marker(
          markerId: MarkerId(listing.id.toString()),
          position: LatLng(listing.latitude, listing.longitude),
          infoWindow: const InfoWindow(),
          icon:
              _parkingMarkerIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          onTap: () => _onMarkerTapped(listing),
        ),
      );
    }

    _markers.value = newMarkers;
  }

  void _addCurrentLocationMarker(Position position) {
    final markerSet = {...markers.value};

    markerSet.removeWhere(
      (marker) => marker.markerId.value == 'current_location',
    );

    markerSet.add(
      Marker(
        markerId: const MarkerId('current_location'),
        position: LatLng(position.latitude, position.longitude),
        infoWindow: const InfoWindow(
          title: 'Your Location',
          snippet: 'Current position',
        ),
        icon:
            _currentLocationMarkerIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );

    _markers.value = markerSet;
  }

  void _onMarkerTapped(Listing listing) {
    // Call the callback provided by the screen
    onParkingMarkerTapped?.call(listing);
    Log.info('Marker tapped for listing: ${listing.title}');
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> centerOnLastKnownLocation() async {
    final lastKnown = await Geolocator.getLastKnownPosition();
    if (lastKnown != null) {
      await mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(lastKnown.latitude, lastKnown.longitude),
            zoom: 14,
          ),
        ),
      );
      _addCurrentLocationMarker(lastKnown);
    }
  }


  // Store all listings to filter locally
  List<Listing> _allListings = [];

  void search(String keyword) {
    if (keyword.isEmpty) {
      // Show all listings when search is cleared
      _updateMarkersFromListings(_allListings);
      return;
    }

    // Filter current listings based on keyword (local search)
    final filteredParkings = _allListings
        .where(
          (parking) =>
              parking.title.toLowerCase().contains(keyword.toLowerCase()) ||
              parking.description.toLowerCase().contains(
                keyword.toLowerCase(),
              ),
        )
        .toList();

    _updateMarkersFromListings(filteredParkings);
  }

  Future<Result<void>?> applyFilters(
    FilterOptions options, {
    ErrorCallback? onError,
    LoadingCallback? onLoading,
    void Function()? onSuccess,
  }) async {
    return await searchListingsCommand.executeExact(
      action: () => _searchListingsWithFilters(options),
      onError: onError,
      onLoading: onLoading,
      onSuccess: (_) => onSuccess?.call(),
    );
  }

  Future<void> _searchListingsWithFilters(FilterOptions filterOptions) async {
    final userLocation = args?.userLocation;
    final bookingTime = args?.bookingTime;

    if (userLocation == null) {
      Log.error('User location is not available for search');
      return;
    }

    // Build search parameters with filters
    final params = SearchListingsParams(
      page: 1,
      size: 20,
      sortBy: _getSortByString(filterOptions.sortBy),
      sortOrder: _getSortOrderString(filterOptions.sortBy),
      latitude: userLocation.lat,
      longitude: userLocation.lng,
      radiusKm: 50.0,
      maxHourlyRate:
          filterOptions.maxPrice >= 100 ? null : filterOptions.maxPrice,
      minHourlyRate: filterOptions.minPrice > 0 ? filterOptions.minPrice : null,
      is247Available: filterOptions.isAvailable24x7 ? true : null,
      spaceTypes:
          filterOptions.spaceTypes.isNotEmpty
              ? filterOptions.spaceTypes.toList()
              : null,
      parkingTypes:
          filterOptions.parkingTypes.isNotEmpty
              ? filterOptions.parkingTypes.toList()
              : null,
      amenityNames: filterOptions.amenityNames.isNotEmpty ? filterOptions.amenityNames.toList() : null,
      startDatetime: bookingTime?.startDateTime?.toUtc().toIso8601String(),
      endDatetime: bookingTime?.endDateTime?.toUtc().toIso8601String(),
    );

    try {
      final listings = await _searchListingUseCase.execute(params);
      _allListings = listings; // Store all listings for local search
      _parkings.value = listings;
      _updateMarkersFromListings(listings);
      _centerMapOnParkingCluster(listings);
    } catch (e) {
      Log.error('Error searching listings with filters: $e');
    }
  }

  void _centerMapOnParkingCluster(List<Listing> listings) {
    if (listings.isEmpty || mapController == null) {
      return;
    }

    if (listings.length == 1) {
      // If only one listing, center on it
      final listing = listings.first;
      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(listing.latitude, listing.longitude),
            zoom: 14,
          ),
        ),
      );
      return;
    }

    // Calculate center position of all parking markers
    double totalLat = 0;
    double totalLng = 0;
    for (final listing in listings) {
      totalLat += listing.latitude;
      totalLng += listing.longitude;
    }
    
    final centerLat = totalLat / listings.length;
    final centerLng = totalLng / listings.length;

    // Calculate bounds to fit all markers
    double minLat = listings.first.latitude;
    double maxLat = listings.first.latitude;
    double minLng = listings.first.longitude;
    double maxLng = listings.first.longitude;

    for (final listing in listings) {
      if (listing.latitude < minLat) minLat = listing.latitude;
      if (listing.latitude > maxLat) maxLat = listing.latitude;
      if (listing.longitude < minLng) minLng = listing.longitude;
      if (listing.longitude > maxLng) maxLng = listing.longitude;
    }

    // Create bounds and animate camera
    final bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    try {
      mapController?.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 100.0), // 100.0 padding
      );
    } catch (e) {
      // Fallback to center position if bounds calculation fails
      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(centerLat, centerLng),
            zoom: 12,
          ),
        ),
      );
    }
  }

  String _getSortByString(SortBy sortBy) {
    switch (sortBy) {
      case SortBy.recommended:
        return SearchQueryParam.sortByCreatedAt;
      case SortBy.distance:
        return SearchQueryParam
            .sortByCreatedAt; // Distance sorting handled by API
      case SortBy.priceLowToHigh:
        return SearchQueryParam.sortByHourlyRate;
      case SortBy.priceHighToLow:
        return SearchQueryParam.sortByHourlyRate;
    }
  }

  String _getSortOrderString(SortBy sortBy) {
    switch (sortBy) {
      case SortBy.recommended:
        return SearchQueryParam.sortOrderDesc;
      case SortBy.distance:
        return SearchQueryParam.sortOrderAsc;
      case SortBy.priceLowToHigh:
        return SearchQueryParam.sortOrderAsc;
      case SortBy.priceHighToLow:
        return SearchQueryParam.sortOrderDesc;
    }
  }
}
