import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';

class EmptyUpcomingBookingsView extends StatelessWidget {
  final VoidCallback? onRefresh;
  
  const EmptyUpcomingBookingsView({
    super.key,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Gradient background icon
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.color.primary.withValues(alpha: 0.1),
                  context.color.tertiary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Icon(
              Icons.calendar_today_outlined,
              size: 40.sp,
              color: context.color.primary,
            ),
          ),
          SizedBox(height: 20.h),
          
          // Title
          Text(
            'No Next Booking',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.color.tertiary,
              fontWeight: FontWeight.w600,
              fontSize: 22.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),
          
          // Description
          Text(
            'Your next parking booking will appear here',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.outline,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          
          // Action button
          GestureDetector(
            onTap: onRefresh,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 10.h,
              ),
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: context.color.primary.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.refresh,
                    size: 16.sp,
                    color: context.color.primary,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Refresh',
                    style: TextStyle(
                      color: context.color.primary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
