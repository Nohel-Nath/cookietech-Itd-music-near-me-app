
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/shimmer_widget.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ParkingBookingSection extends StatelessWidget {
  final Listing listing;
  final VoidCallback? onBookPressed;
  final VoidCallback? onContinuePressed;
  final VoidCallback? onDateRangePressed;
  final VoidCallback? onSeeAllPricing;
  final VoidCallback? onSeeBreakDown;
  final bool isLoadingPrice;
  final double? updatedPrice;
  final bool hasSelectedBooking;
  final String? selectedDateRange;

  const ParkingBookingSection({
    super.key,
    required this.listing,
    this.onBookPressed,
    this.onContinuePressed,
    this.onDateRangePressed,
    this.isLoadingPrice = false,
    this.updatedPrice,
    this.hasSelectedBooking = false,
    this.selectedDateRange,
    this.onSeeAllPricing,
    this.onSeeBreakDown
  });

  Widget _buildShimmerPrice() {
    return Container(
      height: 32.h,
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: ShimmerWidget(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayPrice = updatedPrice ?? listing.hourlyRate;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          if(selectedDateRange != null)
            GestureDetector(
              onTap: onDateRangePressed,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                color: context.color.primary,
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: Colors.white,
                      size: 20.w,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        selectedDateRange!,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    if (isLoadingPrice)
                      _buildShimmerPrice()
                    else
                      RichText(
                        text: TextSpan(
                          style: context.textTheme.headlineSmall?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(text: '\$${displayPrice.toStringAsFixed(2)} '),
                            if(updatedPrice == null)
                              TextSpan(
                                text: '/hr',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey.shade600,
                                ),
                              ),
                          ],
                        ),
                      ),

                    if(updatedPrice == null)
                      GestureDetector(
                        onTap: onSeeAllPricing,
                        child: Text(
                          'See all pricing',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.color.primary,
                          ),
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: onSeeBreakDown,
                        child: Text(
                          'See breakdown',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.color.primary,
                          ),
                        ),
                      )

                  ],
                ),
                SizedBox(
                  width: 190.w,
                  child: PrimaryButton(
                    text: selectedDateRange != null ? 'Continue' : 'Book Slot',
                    onPressed: selectedDateRange != null ? onContinuePressed : onBookPressed,
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
                    borderRadius: 100,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12,)
        ],
      ),
    );
  }
}
