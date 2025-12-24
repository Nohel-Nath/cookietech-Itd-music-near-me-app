
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/amenity_icon.dart';
import 'package:music_near_me/app/presentation/shared/widget/enhanced_facilities_grid.dart';
import 'package:music_near_me/app/presentation/shared/widget/enhanced_chip.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class ParkingAboutTab extends StatefulWidget {
  final Listing listing;

  const ParkingAboutTab({
    super.key,
    required this.listing,
  });

  @override
  State<ParkingAboutTab> createState() => _ParkingAboutTabState();
}

class _ParkingAboutTabState extends State<ParkingAboutTab> {
  bool _isExpanded = false;
  BitmapDescriptor? _customMarkerIcon;

  @override
  void initState() {
    super.initState();
    _loadCustomMarkerIcon();
  }

  Future<void> _loadCustomMarkerIcon() async {
    final icon = await _getCustomMarkerIcon();
    if (mounted) {
      setState(() {
        _customMarkerIcon = icon;
      });
    }
  }

  Future<void> _openExternalMap() async {
    try {
      final parkingLocation = _getParkingLocation();
      final address = _getFormattedAddress();
      
      String mapUrl;
      
      if (Platform.isIOS) {
        // Apple Maps URL scheme
        mapUrl = 'https://maps.apple.com/?q=${Uri.encodeComponent(address)}&ll=${parkingLocation.latitude},${parkingLocation.longitude}';
      } else {
        // Google Maps URL scheme - simplified for better compatibility
        mapUrl = 'https://maps.google.com/?q=${Uri.encodeComponent(address)}';
      }
      
      final uri = Uri.parse(mapUrl);
      
      // Try to launch URL directly without checking canLaunchUrl first
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      
      if (!launched && mounted) {
        // Fallback: try to open in browser
        final browserUrl = 'https://www.google.com/maps/search/${Uri.encodeComponent(address)}';
        final browserUri = Uri.parse(browserUrl);
        await launchUrl(browserUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening map: ${e.toString()}'),
            backgroundColor: context.color.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          _buildTimeAndSpots(context),
          SizedBox(height: 16.h),
          _buildSpaceType(context),
          SizedBox(height: 24.h),
          _buildDescription(context),
          SizedBox(height: 24.h),
          _buildOperator(context),
          SizedBox(height: 24.h),
          _buildFacilities(context),
          SizedBox(height: 24.h),
          _buildTags(context),
          SizedBox(height: 24.h),
          _buildAccessibilityFeatures(context),
          SizedBox(height: 24.h),
          _buildVehicleTypes(context),
          SizedBox(height: 24.h),
          _buildWorkingHours(context),
          SizedBox(height: 24.h),
          _buildAddress(context),
          SizedBox(height: 100.h), // Extra space at bottom for better scrolling
        ],
      ),
    );
  }

  Widget _buildTimeAndSpots(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                AppAssets.icClock
              ),
              SizedBox(width: 8.w),
              Text(
                '05 Mins Away',
                style: context.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                  AppAssets.icCar
              ),
              // Icon(Icons.directions_car, color: context.color.primary, size: 24),
              SizedBox(width: 8.w),
              Text(
                '${widget.listing.totalSpaces} Spots Available',
                style: context.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSpaceType(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: context.color.surfaceDim,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: context.color.primary,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.space_dashboard,
            color: context.color.primary,
            size: 16.w,
          ),
          SizedBox(width: 8.w),
          Text(
            'Space Type: ${widget.listing.spaceType}',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(BuildContext context) {
    final String fullDescription = widget.listing.description.isNotEmpty
        ? widget.listing.description
        : 'No description available for this parking space.';
    final String shortDescription = fullDescription.length > 50
        ? '${fullDescription.substring(0, 50)}...'
        : fullDescription;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: _isExpanded ? fullDescription : shortDescription,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.color.tertiary,
                  height: 1.5,
                ),
              ),
              if (!_isExpanded && fullDescription.length > 50) ...[
                const TextSpan(text: ' '),
                TextSpan(
                  text: 'Read more',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.color.primary,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                ),
              ],
            ],
          ),
        ),
        if (_isExpanded && fullDescription.length > 50) ...[
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(
              'Read less',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildOperator(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Operated by',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: context.color.primary,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundImage: const NetworkImage('https://picsum.photos/80/80?random=6'),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Operator',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: context.color.surfaceDim,
                  shape: BoxShape.circle,
                ),
                child:  SvgPicture.asset(
                    AppAssets.icMessage
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: context.color.surfaceDim,
                  shape: BoxShape.circle,
                ),
                child:  SvgPicture.asset(
                    AppAssets.icCall
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFacilities(BuildContext context) {
    final List<Amenity> facilities = widget.listing.amenities.isNotEmpty
        ? widget.listing.amenities
        : [
            // Default amenities for empty state
            const Amenity(
              id: '1',
              name: 'Basic Parking',
              icon: AmenityIcon.coveredParking,
            ),
          ];

    return EnhancedFacilitiesGrid(
      facilities: facilities,
      title: 'Facilities',
      crossAxisCount: 4,
      spacing: 16.w,
      showAnimation: true,
    );
  }

  Widget _buildWorkingHours(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Available Hours',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: context.color.primary,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.access_time,
                color: context.color.primary,
                size: 20.w,
              ),
              SizedBox(width: 12.w),
              Text(
                widget.listing.is247Available
                    ? '24/7 Available'
                    : '${widget.listing.defaultAvailabilityStartTime} to ${widget.listing.defaultAvailabilityEndTime}',
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.color.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  LatLng _getParkingLocation() {
    return LatLng(widget.listing.latitude, widget.listing.longitude);
  }

  Widget _buildTags(BuildContext context) {
    if (widget.listing.tags.isEmpty) {
      return const SizedBox.shrink();
    }

    return EnhancedChipGroup(
      items: widget.listing.tags.map((tag) => tag.name).toList(),
      title: 'Tags',
      variant: ChipVariant.soft,
      spacing: 8.w,
      runSpacing: 8.h,
    );
  }

  Widget _buildAccessibilityFeatures(BuildContext context) {
    if (widget.listing.accessibilityFeatures.isEmpty) {
      return const SizedBox.shrink();
    }

    return EnhancedChipGroup(
      items: widget.listing.accessibilityFeatures.map((feature) => feature.name).toList(),
      title: 'Accessibility Features',
      variant: ChipVariant.outlined,
      spacing: 8.w,
      runSpacing: 8.h,
      iconBuilder: (item) => Icon(
        Icons.accessible,
        size: 16.w,
        color: context.color.tertiary,
      ),
    );
  }

  Widget _buildVehicleTypes(BuildContext context) {
    if (widget.listing.vehicleTypes.isEmpty) {
      return const SizedBox.shrink();
    }

    return EnhancedChipGroup(
      items: widget.listing.vehicleTypes.map((vehicle) => vehicle.name).toList(),
      title: 'Vehicle Types',
      variant: ChipVariant.outlined,
      spacing: 8.w,
      runSpacing: 8.h,
      iconBuilder: (item) => Icon(
        Icons.directions_car,
        size: 16.w,
        color: context.color.primary,
      ),
    );
  }

  String _getFormattedAddress() {
    final parts = <String>[];
    if (widget.listing.addressLine1.isNotEmpty) parts.add(widget.listing.addressLine1);
    if (widget.listing.addressLine2.isNotEmpty) parts.add(widget.listing.addressLine2);
    if (widget.listing.city.isNotEmpty) parts.add(widget.listing.city);
    if (widget.listing.state.isNotEmpty) parts.add(widget.listing.state);
    if (widget.listing.country.isNotEmpty) parts.add(widget.listing.country);

    return parts.isEmpty ? 'N/A' : parts.join(', ');
  }

  Future<BitmapDescriptor> _getCustomMarkerIcon() async {
    return await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(24, 24)),
      AppAssets.markerIcon,
    );
  }



  Widget _buildAddress(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Address',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: _openExternalMap,
              child: Text(
                'View on Map',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            const Icon(Icons.location_on, color: Colors.grey, size: 20),
            SizedBox(width: 8.w),
            Text(
              _getFormattedAddress(),
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Container(
          height: (203 / 327) * MediaQuery.of(context).size.width,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _getParkingLocation(),
                    zoom: 16.0,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('parking_location'),
                      position: _getParkingLocation(),
                      infoWindow: InfoWindow(
                        title: widget.listing.title,
                        snippet: _getFormattedAddress(),
                      ),
                      icon: _customMarkerIcon ?? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                    ),
                  },
                  myLocationEnabled: false,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                  compassEnabled: false,
                  liteModeEnabled: true, // Use lite mode for better performance
                ),


              ],
            ),
          ),
        ),
      ],
    );
  }
}
