
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllPricingBottomSheet extends StatelessWidget {
  final Listing listing;

  const AllPricingBottomSheet({
    super.key,
    required this.listing,
  });

  static Future<void> show(
    BuildContext context,
    Listing listing,
  ) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AllPricingBottomSheet(
        listing: listing,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Enhanced handle bar
          Container(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Container(
              width: 48.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.color.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),

          // Content with padding
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Enhanced header section
                  _buildHeaderSection(context),
                  SizedBox(height: 32.h),

                  // Pricing cards grid
                  _buildPricingCards(context),
                  SizedBox(height: 24.h),

                  // Enhanced info section
                  _buildInfoSection(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enhanced title section
        Row(
          children: [
            Container(
              width: 4.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: context.color.primary,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              'All Pricing Options',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        
        // Subtitle with better styling
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: context.color.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            listing.title,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.color.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPricingCards(BuildContext context) {
    final pricingOptions = [
      {
        'title': 'Hourly Rate',
        'price': listing.hourlyRate,
        'period': 'per hour',
        'icon': Icons.access_time,
        'color': const Color(0xFF2196F3), // Blue
      },
      {
        'title': 'Daily Rate', 
        'price': listing.dailyRate,
        'period': 'per day',
        'icon': Icons.calendar_today,
        'color': const Color(0xFF4CAF50), // Green
      },
      {
        'title': 'Weekly Rate',
        'price': listing.weeklyRate, 
        'period': 'per week',
        'icon': Icons.date_range,
        'color': const Color(0xFFFF9800), // Orange
      },
      {
        'title': 'Monthly Rate',
        'price': listing.monthlyRate,
        'period': 'per month', 
        'icon': Icons.calendar_view_month,
        'color': const Color(0xFF9C27B0), // Purple
      },
    ];

    return Column(
      children: pricingOptions.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        
        return Container(
          margin: EdgeInsets.only(bottom: index < pricingOptions.length - 1 ? 12.h : 0),
          child: _buildEnhancedPricingCard(
            context,
            option['title'] as String,
            '\$${(option['price'] as double).toStringAsFixed(2)}',
            option['period'] as String,
            option['icon'] as IconData,
            option['color'] as Color,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEnhancedPricingCard(
    BuildContext context,
    String title,
    String price,
    String period,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Simple icon
          Icon(
            icon,
            color: context.color.primary,
            size: 24.w,
          ),
          SizedBox(width: 12.w),
          
          // Content section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.color.onSurface,
                  ),
                ),
                Text(
                  period,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          
          // Simple price
          Text(
            price,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: context.color.primary,
                size: 20.w,
              ),
              SizedBox(width: 8.w),
              Text(
                'Pricing Information',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.color.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          
          // Info items with better formatting
          _buildInfoItem(context, '💰', 'Longer bookings may offer better value'),
          SizedBox(height: 8.h),
          _buildInfoItem(context, '📋', 'Final price includes service fees and taxes'),
          SizedBox(height: 8.h),
          _buildInfoItem(
            context, 
            '🕒', 
            'Availability: ${listing.is247Available ? 'Open 24/7' : '${listing.defaultAvailabilityStartTime} - ${listing.defaultAvailabilityEndTime}'}',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, String emoji, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          emoji,
          style: TextStyle(fontSize: 16.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            text,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}