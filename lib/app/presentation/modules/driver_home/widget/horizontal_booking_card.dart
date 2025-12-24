import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HorizontalBookingCard extends StatefulWidget {
  final Booking booking;
  final int index;
  final double width;

  const HorizontalBookingCard({
    super.key,
    required this.booking,
    this.index = 0,
    this.width = 280,
  });

  @override
  State<HorizontalBookingCard> createState() => _HorizontalBookingCardState();
}

class _HorizontalBookingCardState extends ScreenState<HorizontalBookingCard>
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
        width: widget.width.w,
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
        child: IntrinsicHeight(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with image and basic info
              _buildBookingHeader(context),
              SizedBox(height: 12.h),
              
              // Booking timeline and details
              _buildBookingTimeline(context),
              SizedBox(height: 12.h),
              
              // Location info
              _buildLocationInfo(context),
              
              const Spacer(),
              
              // Action button
              _buildActionButton(context),
            ],
          ),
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
              SizedBox(height: 6.h),
              Text(
                listing?.title ?? 'Unknown Parking',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onSurface,
                ),
              ),
              SizedBox(height: 6.h),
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
        image: image != null
            ? DecorationImage(

                image: NetworkImage(Fileutlis.getNetworkImagePath(image)),

                fit: BoxFit.cover,
              )
            : null,
      ),
      child: image == null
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
          SizedBox(height: 8.h),
          
          // Status info
          _buildStatusInfo(context, timeRemaining),
        ],
      ),
    );
  }

  Widget _buildTimeInfo(BuildContext context, String label, String time, IconData icon) {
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
          style: context.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: context.color.onSurface,
            fontSize: 11.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusInfo(BuildContext context, Duration timeRemaining) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    timeRemaining.isNegative ? Icons.play_circle : Icons.timer,
                    color: context.color.tertiary,
                    size: 14.w,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    timeRemaining.isNegative ? 'STARTED' : 'STARTS IN',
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
                timeRemaining.isNegative 
                  ? 'In Progress' 
                  : _formatTimeRemaining(timeRemaining),
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onSurface,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationInfo(BuildContext context) {
    final listing = widget.booking.listing;
    return Row(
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
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _navigateToBookingDetails(context),
        icon: Icon(Icons.visibility, size: 16.sp),
        label: const Text('View Details'),
        style: ElevatedButton.styleFrom(
          backgroundColor: context.color.primary,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 10.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 0,
        ),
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

  String _formatTimeRemaining(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  void _navigateToBookingDetails(BuildContext context) {
    context.pushNamed(AppRoutes.bookingDetails.name, extra: widget.booking.id);
  }
}
