
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/view_model/booking_time_view_model.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingTimeSelector extends StatelessWidget {
  final BookingTimeViewModel bookingTimeViewModel;
  final VoidCallback? onTimeSelectionTap;

  const BookingTimeSelector({
    super.key,
    required this.bookingTimeViewModel,
    this.onTimeSelectionTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTimeSelectionTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12.0,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 24.0,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
          ],
        ),
        child: StateBuilder(
          state: bookingTimeViewModel.bookingTimeState,
          builder: (context, bookingTime, _) {
            return Row(
              children: [
                // Arriving time section
                Expanded(
                  child: _buildTimeSection(
                    context: context,
                    title: 'Arriving time',
                    date: bookingTime.startDateFormatted ?? 'Select Date',
                    time: bookingTime.startTimeFormatted ?? 'Select Time',
                    hasValue: bookingTime.startDateFormatted != null,
                  ),
                ),

                // Swap icon with enhanced styling
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 12.w),
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: context.color.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.swap_horiz,
                    size: 24.sp,
                    color: context.color.primary,
                  ),
                ),

                // Exit time section
                Expanded(
                  child: _buildTimeSection(
                    context: context,
                    title: 'Exit time',
                    date: bookingTime.endDateFormatted ?? 'Select Date',
                    time: bookingTime.endTimeFormatted ?? 'Select Time',
                    hasValue: bookingTime.endDateFormatted != null,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTimeSection({
    required BuildContext context,
    required String title,
    required String date,
    required String time,
    required bool hasValue,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Title with icon
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.schedule,
                size: 12.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              title,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.color.tertiary.withValues(alpha: 0.8),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        
        // Date text
        Text(
          date,
          style: context.textTheme.titleMedium?.copyWith(
            color: hasValue ? context.color.tertiary : Colors.grey.shade500,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        
        // Time text
        Text(
          time,
          style: context.textTheme.bodyMedium?.copyWith(
            color: hasValue ? context.color.primary : Colors.grey.shade400,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
