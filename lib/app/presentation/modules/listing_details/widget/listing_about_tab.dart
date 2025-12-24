  
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class ListingAboutTab extends StatefulWidget {
  final Listing listing;

  const ListingAboutTab({
    super.key,
    required this.listing,
  });

  @override
  State<ListingAboutTab> createState() => _ListingAboutTabState();
}

class _ListingAboutTabState extends State<ListingAboutTab> {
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
      final listingLocation = _getListingLocation();
      final address = _buildFullAddress();
      
      String mapUrl;
      
      if (Platform.isIOS) {
        // Apple Maps URL scheme
        mapUrl = 'https://maps.apple.com/?q=${Uri.encodeComponent(address)}&ll=${listingLocation.latitude},${listingLocation.longitude}';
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
          SizedBox(height: 24.h),
          _buildDescription(context),
          SizedBox(height: 24.h),
          _buildFacilities(context),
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

  Widget _buildDescription(BuildContext context) {
    final String fullDescription = widget.listing.description.isNotEmpty 
        ? widget.listing.description 
        : 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.';
    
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
                style: context.textTheme.bodyMedium?.copyWith(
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

  Widget _buildFacilities(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Facilities',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 16,
            crossAxisSpacing: 32,
            childAspectRatio: 0.7,
          ),
          itemCount: widget.listing.amenities.length,
          itemBuilder: (context, index) {
            final amenity = widget.listing.amenities[index];
            return _buildFacilityItem(context, amenity);
          },
        ),
      ],
    );
  }

  Widget _buildFacilityItem(BuildContext context, Amenity amenity) {
    return SizedBox(
      width: 54.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: context.color.surfaceDim,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              amenity.icon.path,
              width: 24.w,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                context.color.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            amenity.name,
            style: context.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
              overflow: TextOverflow.ellipsis
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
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
            color: context.color.surfaceContainer,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: context.color.outline.withAlpha(31),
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
                    : '${_formatTime(widget.listing.defaultAvailabilityStartTime)} to ${_formatTime(widget.listing.defaultAvailabilityEndTime)}',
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
            Icon(Icons.location_on, color: Colors.grey, size: 20),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                _buildFullAddress(),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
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
                    target: _getListingLocation(),
                    zoom: 16.0,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('listing_location'),
                      position: _getListingLocation(),
                      infoWindow: InfoWindow(
                        title: widget.listing.title,
                        snippet: _buildFullAddress(),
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

  String _buildFullAddress() {
    final parts = <String>[];
    if (widget.listing.addressLine1.isNotEmpty) parts.add(widget.listing.addressLine1);
    if (widget.listing.addressLine2.isNotEmpty) parts.add(widget.listing.addressLine2);
    if (widget.listing.city.isNotEmpty) parts.add(widget.listing.city);
    if (widget.listing.state.isNotEmpty) parts.add(widget.listing.state);
    if (widget.listing.postalCode.isNotEmpty) parts.add(widget.listing.postalCode);
    if (widget.listing.country.isNotEmpty) parts.add(widget.listing.country);
    
    return parts.isEmpty ? 'Address not specified' : parts.join(', ');
  }

  /// Format time string to HH:MM AM/PM format
  String _formatTime(String timeString) {
    try {
      // Parse the time string (assuming it's in HH:MM:SS format)
      final timeParts = timeString.split(':');
      if (timeParts.length >= 2) {
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        
        // Convert to 12-hour format
        final period = hour >= 12 ? 'PM' : 'AM';
        final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        
        // Format with leading zeros for minutes
        final formattedMinute = minute.toString().padLeft(2, '0');
        
        return '$displayHour:$formattedMinute $period';
      }
    } catch (e) {
      // If parsing fails, return the original string
      return timeString;
    }
    
    // Return original string if format is unexpected
    return timeString;
  }

  LatLng _getListingLocation() {
    // Use the listing's actual coordinates
    return LatLng(widget.listing.latitude, widget.listing.longitude);
  }

  Future<BitmapDescriptor> _getCustomMarkerIcon() async {
    return await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(24, 24)),
      AppAssets.markerIcon,
    );
  }
}
