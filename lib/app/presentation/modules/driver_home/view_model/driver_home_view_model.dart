  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/entities/parking_entity.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/domain/use_case/get_driver_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_my_bookings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/search_listings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_current_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/select_driver_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/switch_role_use_case.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:geolocator/geolocator.dart';

class DriverHomeViewModel extends ViewModel {
  List<ParkingEntity> popularParking = [];

  DriverHomeViewModel() {
    _init();
  }

  void _init() async {
    await _getDriverLocation();
    fetchListings();
  }

  late final MutableState<PlaceEntity?> _driverLocation =
      createMutableState<PlaceEntity?>(initialValue: null);

  DataState<PlaceEntity?> get driverLocation => _driverLocation;

  late final UpdateCurrentLocationUseCase _updateCurrentLocationUseCase =
      inject<UpdateCurrentLocationUseCase>();

  late final SelectDriverLocationUseCase _selectPlaceDetailsUseCase =
      inject<SelectDriverLocationUseCase>();

  late final GetDriverLocationUseCase _getDriverLocationUseCase =
      inject<GetDriverLocationUseCase>();

  late final SearchListingsUseCase _searchListingUseCase =
      inject<SearchListingsUseCase>();

  late final GetMyBookingsUseCase _getMyBookingsUseCase =
      inject<GetMyBookingsUseCase>();

  late final SwitchRoleUseCase _switchRoleUseCase = inject<SwitchRoleUseCase>();

  late final CommandState<List<Booking>> upcomingBookingsCommand =
      createCommandState<List<Booking>>(action: _getUpcomingBookings);

  late final CommandState<List<Listing>> nearbyListingCommand =
      createCommandState<List<Listing>>(action: _getNearbyListings);

  late final CommandState<List<Listing>> popularListingCommand =
      createCommandState<List<Listing>>(action: _getPopularListings);

  late final CommandState<UserRole> switchRoleCommand = createCommandState(
    action: _switchRole,
  );

  Future<void> selectPlace(String placeId) async {
    await _selectPlaceDetailsUseCase
        .call(placeId)
        .then((PlaceEntity? place) {
          if (place != null) {
            _driverLocation.value = place;
          } else {
            Log.error('Failed to select place with ID: $placeId');
          }
        })
        .catchError((dynamic error, StackTrace stackTrace) {
          Log.error('Error selecting place: $error');
        });
  }

  void fetchListings() async {
    upcomingBookingsCommand.execute();
    nearbyListingCommand.execute();
    popularListingCommand.execute();
  }

  Future<void> onSelectCurrentLocation() async {
    final position = await _fetchCurrentLocation();
    if (position == null) {
      Log.error('Failed to fetch current location');
      return;
    }

    final param = CurrentLocationParam(
      lat: position.latitude,
      lng: position.longitude,
    );

    await _updateCurrentLocationUseCase
        .call(param)
        .then((PlaceEntity? place) {
          if (place != null) {
            _driverLocation.value = place;
          } else {
            Log.error('Failed to update current location');
          }
        })
        .catchError((dynamic error, StackTrace stackTrace) {
          Log.error('Error updating current location: $error');
        });
  }

  Future<Position?> _fetchCurrentLocation() async {
    try {
      // First try to get the last known position
      Position? position = await Geolocator.getLastKnownPosition();

      // If no last known position, get current position
      position ??= await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
          timeLimit: Duration(seconds: 10),
        ),
      );

      // Use the GetPlaceFromLocationUseCase to get place details from coordinates

      return position;
    } catch (e) {
      Log.error('Error fetching current location: $e');
      return null;
    }
  }

  Future<void> _getDriverLocation() async {
    await _getDriverLocationUseCase
        .call(forceRefresh: true)
        .then((PlaceEntity? place) async {
          if (place != null) {
            _driverLocation.value = place;
          } else {
            await onSelectCurrentLocation();
          }
        })
        .catchError((dynamic error, StackTrace stackTrace) {
          Log.error('Error getting driver location: $error');
        });
  }

  Future<List<Listing>> _getNearbyListings() async {
    final driverLocation = _driverLocation.value;
    if (driverLocation == null) {
      Log.error('Driver location is not set');
      throw Exception('Driver location is not set');
    }

    final params = SearchListingsParams(
      page: 1,
      size: 5,
      sortBy: SearchQueryParam.sortByCreatedAt,
      sortOrder: SearchQueryParam.sortOrderAsc,
      latitude: driverLocation.lat,
      longitude: driverLocation.lng,
      category: ListingCategory.nearby,
    );

    return _searchListingUseCase.execute(params);
  }

  Future<List<Listing>> _getPopularListings() async {
    final driverLocation = _driverLocation.value;
    if (driverLocation == null) {
      Log.error('Driver location is not set');
      throw Exception('Driver location is not set');
    }

    final params = SearchListingsParams(
      page: 1,
      size: 5,
      sortBy: SearchQueryParam.sortByCreatedAt,
      latitude: driverLocation.lat,
      longitude: driverLocation.lng,
      sortOrder: SearchQueryParam.sortOrderAsc,
      category: ListingCategory.popular,
    );

    return _searchListingUseCase.execute(params);
  }

  Future<List<Booking>> _getUpcomingBookings() async {
    const params = GetMyBookingsParams(
      status: BookingStatus.confirmed,
      page: 1,
      size: 3, // Max 3 bookings for home screen
    );

    final bookings = await _getMyBookingsUseCase.execute(params);

    // Backend API already sends recent bookings in correct order
    return bookings;
  }

  Future<UserRole> _switchRole() {
    return _switchRoleUseCase.call();
  }
}
