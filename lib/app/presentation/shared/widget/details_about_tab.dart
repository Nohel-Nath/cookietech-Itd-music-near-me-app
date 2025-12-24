import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/presentation/shared/widget/enhanced_chip.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class DetailsAboutTab extends StatefulWidget {
  final Listing listing;
  final HostProfile? hostProfile;
  final bool isHostProfileLoading;
  final bool hasHostProfileError;

  final bool useFileutlis;

  final bool useFileUtils;

  final bool hideCallAction;

  const DetailsAboutTab({
    super.key,
    required this.listing,
    this.hostProfile,
    this.isHostProfileLoading = false,
    this.hasHostProfileError = false,

    this.useFileutlis = false,

    this.useFileUtils = false,

    this.hideCallAction = false,
  });

  @override
  State<DetailsAboutTab> createState() => _DetailsAboutTabState();
}

class _DetailsAboutTabState extends State<DetailsAboutTab> {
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
      final location = _getLocation();
      final address = widget.listing.getFormattedAddress();

      String mapUrl;

      if (Platform.isIOS) {
        // Apple Maps URL scheme
        mapUrl =
            'https://maps.apple.com/?q=${Uri.encodeComponent(address)}&ll=${location.latitude},${location.longitude}';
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
        final browserUrl =
            'https://www.google.com/maps/search/${Uri.encodeComponent(address)}';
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

  Future<void> _makePhoneCall(String phoneNumber) async {
    try {
      final uri = Uri.parse('tel:$phoneNumber');
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Could not launch phone dialer'),
            backgroundColor: context.color.error,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error making phone call: ${e.toString()}'),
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
          _buildDescription(context),
          SizedBox(height: 24.h),
          _buildFacilities(context),
          SizedBox(height: 24.h),
          _buildSpaceType(context),
          SizedBox(height: 24.h),
          _buildTags(context),
          SizedBox(height: 24.h),
          _buildAccessibilityFeatures(context),
          SizedBox(height: 24.h),
          _buildVehicleTypes(context),
          SizedBox(height: 24.h),
          _buildWorkingHours(context),
          SizedBox(height: 24.h),
          _buildParkingOwner(context),
          SizedBox(height: 24.h),
          _buildAddress(context),
          SizedBox(height: 100.h), // Extra space at bottom for better scrolling
        ],
      ),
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

  Widget _buildFacilities(BuildContext context) {
    if (widget.listing.amenities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Facilities',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_12.h),
        Wrap(
          spacing: 32,
          runSpacing: 16,
          children: widget.listing.amenities.map((facility) {
            return _buildFacilityItem(context, facility);
          }).toList(),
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
              overflow: TextOverflow.ellipsis,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSpaceType(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Space Type',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_12.h),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: dimen_12.w,
            vertical: dimen_8.h,
          ),
          decoration: BoxDecoration(
            color: lightGrey,
            borderRadius: BorderRadius.circular(dimen_8.r),
            border: Border.all(color: context.color.primary, width: 1),
          ),
          child: Row(
            children: [
              Icon(
                Icons.location_city,
                color: context.color.primary,
                size: dimen_20.w,
              ),
              SizedBox(width: dimen_8.w),
              Text(
                widget.listing.spaceType,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: greyTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTags(BuildContext context) {
    if (widget.listing.tags.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tags',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_12.h),
        Wrap(
          spacing: dimen_12.w,
          runSpacing: dimen_12.h,
          children: widget.listing.tags.map((tag) {
            return _buildTagChip(context, tag);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTagChip(BuildContext context, ListingTag tag) {
    return EnhancedChip(
      label: tag.name,
      variant: ChipVariant.soft,
      padding: EdgeInsets.symmetric(
        horizontal: dimen_12.w,
        vertical: dimen_8.h,
      ),
    );
  }

  Widget _buildAccessibilityFeatures(BuildContext context) {
    if (widget.listing.accessibilityFeatures.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Accessibility Features',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_12.h),
        Wrap(
          spacing: dimen_12.w,
          runSpacing: dimen_12.h,
          children: widget.listing.accessibilityFeatures.map((feature) {
            return _buildAccessibilityFeatureChip(context, feature);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAccessibilityFeatureChip(
    BuildContext context,
    AccessibilityFeature feature,
  ) {
    return EnhancedChip(
      label: feature.name,
      variant: ChipVariant.outlined,
      padding: EdgeInsets.symmetric(
        horizontal: dimen_12.w,
        vertical: dimen_8.h,
      ),
      icon: Icon(Icons.accessible, size: 16.w, color: context.color.tertiary),
    );
  }

  Widget _buildVehicleTypes(BuildContext context) {
    if (widget.listing.vehicleTypes.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Vehicle Types',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_12.h),
        Wrap(
          spacing: dimen_12.w,
          runSpacing: dimen_12.h,
          children: widget.listing.vehicleTypes.map((vehicleType) {
            return _buildVehicleTypeChip(context, vehicleType);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildVehicleTypeChip(BuildContext context, VehicleType vehicleType) {
    return EnhancedChip(
      label: vehicleType.name,
      variant: ChipVariant.outlined,
      padding: EdgeInsets.symmetric(
        horizontal: dimen_12.w,
        vertical: dimen_8.h,
      ),
      icon: Icon(
        Icons.directions_car,
        size: 16.w,
        color: context.color.primary,
      ),
    );
  }

  Widget _buildWorkingHours(BuildContext context) {
    final workingHours = widget.listing.is247Available
        ? '24/7 Available'
        : '${widget.listing.defaultAvailabilityStartTime} - ${widget.listing.defaultAvailabilityEndTime}';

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
            border: Border.all(color: context.color.primary, width: 1),
          ),
          child: Row(
            children: [
              Icon(Icons.access_time, color: context.color.primary, size: 20.w),
              SizedBox(width: 12.w),
              Text(
                workingHours,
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

  Widget _buildParkingOwner(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Parking Owner',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16.h),
        _buildParkingOwnerContent(context),
      ],
    );
  }

  Widget _buildParkingOwnerContent(BuildContext context) {
    // Show loading shimmer if loading
    if (widget.isHostProfileLoading) {
      return _buildHostProfileShimmer(context);
    }

    // Hide section if error occurred
    if (widget.hasHostProfileError || widget.hostProfile == null) {
      return const SizedBox.shrink();
    }

    final hostProfile = widget.hostProfile!;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.color.primary, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Owner Header
          Row(
            children: [
              // Owner Avatar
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
                  radius: 22.r,
                  backgroundImage: hostProfile.profileImageUrl != null
                      ? NetworkImage(
                          Fileutlis.getNetworkImagePath(
                            hostProfile.profileImageUrl!,
                          ),
                        )
                      : null,
                  backgroundColor: Colors.grey.shade300,
                  child: hostProfile.profileImageUrl == null
                      ? Icon(
                          Icons.person,
                          color: Colors.grey.shade600,
                          size: 24.sp,
                        )
                      : null,
                ),
              ),
              SizedBox(width: 16.w),

              // Owner Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Owner Name
                    Text(
                      hostProfile.displayName,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.color.onSurface,
                      ),
                    ),

                    // Joined Date
                    SizedBox(height: 4.h),
                    Text(
                      hostProfile.formattedJoinedDate,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              // Verification Badge
              if (hostProfile.isVerified)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: dimen_8.w,
                    vertical: dimen_4.h,
                  ),
                  decoration: BoxDecoration(
                    color: lightGrey,
                    borderRadius: BorderRadius.circular(dimen_12.r),
                    border: Border.all(color: greyBorderColor, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified,
                        color: context.color.primary,
                        size: dimen_14.w,
                      ),
                      SizedBox(width: dimen_4.w),
                      Text(
                        'Verified',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          // Contact Actions (only if phone is available and call action is not hidden)
          if (hostProfile.phone != null && !widget.hideCallAction) ...[
            SizedBox(height: dimen_16.h),
            GestureDetector(
              onTap: () => _makePhoneCall(hostProfile.phone!),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: dimen_12.h),
                decoration: BoxDecoration(
                  color: context.color.primary,
                  borderRadius: BorderRadius.circular(dimen_8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, color: Colors.white, size: dimen_18.w),
                    SizedBox(width: dimen_8.w),
                    Text(
                      'Call Host',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHostProfileShimmer(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
          // Avatar shimmer
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 16.w),

          // Content shimmer
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name shimmer
                Container(
                  height: 16.h,
                  width: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 8.h),

                // Rating shimmer
                Container(
                  height: 14.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),

          // Action buttons shimmer
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  LatLng _getLocation() {
    return LatLng(widget.listing.latitude, widget.listing.longitude);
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
            Expanded(
              child: Text(
                widget.listing.getFormattedAddress(),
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
            border: Border.all(color: context.color.primary, width: 1),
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
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _getLocation(),
                    zoom: 16.0,
                  ),
                  markers: {
                    Marker(
                      markerId: MarkerId(widget.listing.title),
                      position: _getLocation(),
                      infoWindow: InfoWindow(
                        title: widget.listing.title,
                        snippet: widget.listing.getFormattedAddress(),
                      ),
                      icon:
                          _customMarkerIcon ??
                          BitmapDescriptor.defaultMarkerWithHue(
                            BitmapDescriptor.hueBlue,
                          ),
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
