
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/parking_basic_info.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingHeader extends StatelessWidget {
  final Listing listing;

  const BookingHeader({
    super.key,
    required this.listing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reuse ParkingBasicInfo component
          ParkingBasicInfo(
            listing: listing,
            showSendButton: false,
            showPadding: false,
          ),
          
          SizedBox(height: 24.h),
          
          // Book a Slot Header
          Text(
            'BOOK A SLOT',
            style: context.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // Date Range Selection
          Text(
            'Select Date Range',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
              fontSize: 18.sp,
            ),
          ),
          
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
