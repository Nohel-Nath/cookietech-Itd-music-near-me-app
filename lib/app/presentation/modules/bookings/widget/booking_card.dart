  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/presentation/modules/messaging/messaging_navigation_helper.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class BookingCard extends StatefulWidget {
  final Booking booking;
  final int index;
  final String? currentUserId;
  final bool isCompleted;

  const BookingCard({
    super.key,
    required this.booking,
    this.index = 0,
    this.currentUserId,
    this.isCompleted = false,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends ScreenState<BookingCard>
    with TickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 600 + (widget.index * 100)),
      vsync: this,
    );

    // Start animation after a small delay based on index
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigateToBookingDetails(context),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: context.color.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: context.color.primary.withValues(alpha: 0.1),
              blurRadius: 12.0,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20.0,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
            const BoxShadow(
              color: Colors.white,
              blurRadius: 0,
              offset: Offset(0, 1),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          children: [
            // Main booking information
            _buildBookingHeader(context),
            SizedBox(height: 16.h),

            // Booking timeline and details
            _buildBookingTimeline(context),
            SizedBox(height: 16.h),

            // Location and actions row
            _buildLocationAndActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingHeader(BuildContext context) {
    final listing = widget.booking.listing;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Compact image
        _buildCompactImage(context, listing?.images.first),
        SizedBox(width: 12.w),

        // Booking info
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Rating only
              _buildRating(context, listing),
              SizedBox(height: 8.h),
              Text(
                listing?.title ?? 'Unknown Parking',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onSurface,
                ),
              ),
              SizedBox(height: 8.h),
              // Total amount
              Text(
                '\$${widget.booking.totalAmount.toStringAsFixed(2)}',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: context.color.primary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        // Message or Rebook icon (bottom aligned)
        Align(
          alignment: Alignment.bottomCenter,
          child: _buildActionIcon(
            context,
            widget.isCompleted ? Icons.refresh : Icons.message,
            widget.isCompleted ? 'Rebook' : 'Message',
            widget.isCompleted
                ? () => _rebookParking(context)
                : () => _openMessage(context),
          ),
        ),
      ],
    );
  }

  Widget _buildCompactImage(BuildContext context, String? image) {
    return Container(
      width: 80.w,
      height: 80.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        image:
            image != null
                ? DecorationImage(
  
                  image: NetworkImage(Fileutlis.getNetworkImagePath(image)),
  
                  fit: BoxFit.cover,
                )
                : null,
      ),
      child:
          image == null
              ? Icon(
                Icons.local_parking,
                size: 32.sp,
                color: Colors.grey.shade400,
              )
              : null,
    );
  }

  Widget _buildRating(BuildContext context, Listing? listing) {
    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 18),
        SizedBox(width: 4.w),
        Text(
          listing?.rating.toStringAsFixed(1) ?? '0.0',
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildBookingTimeline(BuildContext context) {
    final startTime = widget.booking.startDateTime;
    final endTime = widget.booking.endDateTime;
    final duration = endTime.difference(startTime);
    final timeRemaining = startTime.difference(DateTime.now());

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Time range row
          Row(
            children: [
              Expanded(
                child: _buildTimeInfo(
                  context,
                  'START',
                  _formatDateTime(startTime),
                  Icons.login,
                ),
              ),
              Container(
                width: 2.w,
                height: 20.h,
                color: context.color.primary.withValues(alpha: 0.3),
              ),
              Expanded(
                child: _buildTimeInfo(
                  context,
                  'END',
                  _formatDateTime(endTime),
                  Icons.logout,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // Duration and countdown row
          Row(
            children: [
              Expanded(
                child: _buildDurationInfo(
                  context,
                  'DURATION',
                  _formatDuration(duration),
                  Icons.schedule,
                ),
              ),
              Expanded(
                child: _buildDurationInfo(
                  context,
                  timeRemaining.isNegative ? 'STARTED' : 'STARTS IN',
                  timeRemaining.isNegative
                      ? 'In Progress'
                      : _formatTimeRemaining(timeRemaining),
                  timeRemaining.isNegative ? Icons.play_circle : Icons.timer,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeInfo(
    BuildContext context,
    String label,
    String time,
    IconData icon,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: context.color.primary, size: 14.w),
            SizedBox(width: 4.w),
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.color.primary,
                fontWeight: FontWeight.w600,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          time,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: context.color.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildDurationInfo(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: context.color.tertiary, size: 14.w),
            SizedBox(width: 4.w),
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.color.tertiary,
                fontWeight: FontWeight.w600,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: context.color.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildLocationAndActions(BuildContext context) {
    final listing = widget.booking.listing;
    return Row(
      children: [
        // Location info
        Expanded(
          child: Row(
            children: [
              Icon(
                Icons.location_on,
                color: context.color.tertiary,
                size: 16.w,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  listing?.getFormattedAddress() ?? 'Address not available',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),

        // Navigation icon only
        _buildActionIcon(
          context,
          Icons.navigation,
          'Navigate',
          () => _navigateToLocation(context),
        ),
      ],
    );
  }

  Widget _buildActionIcon(
    BuildContext context,
    IconData icon,
    String tooltip,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36.w,
        height: 36.h,
        decoration: BoxDecoration(
          color: context.color.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: context.color.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Icon(icon, color: context.color.primary, size: 18.w),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    final year = dateTime.year.toString().substring(2); // Last 2 digits of year
    return '$hour:$minute $month/$day/$year';
  }

  String _formatDuration(Duration duration) {
    final months = (duration.inDays / 30).floor();
    final days = duration.inDays % 30;
    final hours = duration.inHours % 24;

    final parts = <String>[];

    if (months > 0) {
      parts.add('${months}mo');
    }
    if (days > 0) {
      parts.add('${days}d');
    }
    if (hours > 0) {
      parts.add('${hours}h');
    }

    // If duration is less than an hour, show minutes
    if (parts.isEmpty) {
      final minutes = duration.inMinutes;
      if (minutes > 0) {
        parts.add('${minutes}m');
      } else {
        parts.add('0m');
      }
    }

    return parts.join(' ');
  }

  String _formatTimeRemaining(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  Future<void> _navigateToLocation(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      // Show loading indicator
      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);

      // Get listing details using the listing ID from booking
      final getListingUseCase = inject<GetListingUseCase>();
      final listing = await getListingUseCase.execute(widget.booking.listingId);

      hideLoading();

      // Get the listing location coordinates
      final latitude = listing.latitude;
      final longitude = listing.longitude;

      // Create map URLs for different platforms
      Uri mapUrl;

      if (Platform.isIOS) {
        // Apple Maps URL for iOS
        mapUrl = Uri.parse('maps:?daddr=$latitude,$longitude&dirflg=d');

        // Fallback to Google Maps if Apple Maps is not available
        if (!await canLaunchUrl(mapUrl)) {
          mapUrl = Uri.parse(
            'https://maps.google.com/maps?daddr=$latitude,$longitude&dirflg=d',
          );
        }
      } else {
        // Google Maps URL for Android
        mapUrl = Uri.parse('google.navigation:q=$latitude,$longitude&mode=d');

        // Fallback to web Google Maps if Google Maps app is not available
        if (!await canLaunchUrl(mapUrl)) {
          mapUrl = Uri.parse(
            'https://maps.google.com/maps?daddr=$latitude,$longitude&dirflg=d',
          );
        }
      }

      // Launch the map application
      if (await canLaunchUrl(mapUrl)) {
        await launchUrl(mapUrl, mode: LaunchMode.externalApplication);
      } else {
        // Show error if no map app is available
        if (mounted) {
          messenger.showSnackBar(
            const SnackBar(
              content: Text('No map application available'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Handle any errors
      hideLoading();
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('Failed to open navigation: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _openMessage(BuildContext context) {
    if (widget.currentUserId != null) {
      MessagingNavigationHelper.navigateToChatRoom(
        context,
        roomId: widget.booking.id,
        currentUserId: widget.currentUserId!,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to open messages: User not authenticated'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  Future<void> _rebookParking(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);

    try {
      // Show loading indicator
      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);

      // Get listing details using the listing ID from booking
      final getListingUseCase = inject<GetListingUseCase>();
      final listing = await getListingUseCase.execute(widget.booking.listingId);

      hideLoading();

      // Navigate to parking details screen for rebooking
      if (mounted) {
        context.pushNamed(AppRoutes.parkingDetails.name, extra: listing);
      }
    } catch (e) {
      // Handle any errors
      hideLoading();
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('Failed to load parking details: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _navigateToBookingDetails(BuildContext context) {
    context.pushNamed(AppRoutes.bookingDetails.name, extra: widget.booking.id);
  }
}
