
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PricingBreakdownBottomSheet extends StatelessWidget {
  final CalculatePrice calculatePrice;

  const PricingBreakdownBottomSheet({
    super.key,
    required this.calculatePrice,
  });

  static Future<void> show(
    BuildContext context,
    CalculatePrice calculatePrice,
  ) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PricingBreakdownBottomSheet(
        calculatePrice: calculatePrice,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Padding(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
            child: Column(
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
                      'Pricing Breakdown',
                      style: context.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: context.color.onSurface,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                // Duration breakdown
                if (calculatePrice.breakdown.hasBreakdown) ...[
                  _buildDurationCard(context),
                  SizedBox(height: 20.h),
                ],

                // Pricing breakdown card
                _buildPricingCard(context),
                
                SizedBox(height: 20.h),

                // Additional info card
                _buildInfoCard(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationCard(BuildContext context) {
    return Container(
      width: double.infinity,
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
          Icon(
            Icons.access_time,
            color: context.color.primary,
            size: 20.w,
          ),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Duration',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.color.onSurface,
                ),
              ),
              Text(
                calculatePrice.breakdown.formattedDuration,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.color.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Price Breakdown',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.color.onSurface,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Line items
          if (calculatePrice.lineItems.hasLineItems) ...[
            ...calculatePrice.lineItems.getFormattedLineItems().map(
              (item) => _buildPriceRow(context, item['label']!, item['amount']!),
            ),
          ],

          // Subtotal
          _buildPriceRow(context, 'Subtotal', '\$${calculatePrice.subtotal.toStringAsFixed(2)}'),

          // Service fees and taxes
          if (calculatePrice.driverServiceFee > 0)
            _buildPriceRow(
              context,
              'Service Fee (${(calculatePrice.driverServiceFeePercentage * 100).toStringAsFixed(1)}%)',
              '\$${calculatePrice.driverServiceFee.toStringAsFixed(2)}',
            ),

          if (calculatePrice.additionalTax > 0)
            _buildPriceRow(
              context,
              'Tax (${(calculatePrice.taxPercentage * 100).toStringAsFixed(1)}%)',
              '\$${calculatePrice.additionalTax.toStringAsFixed(2)}',
            ),

          // Divider
          Container(
            margin: EdgeInsets.symmetric(vertical: 16.h),
            height: 1.h,
            color: context.color.primary.withValues(alpha: 0.2),
          ),

          // Total with enhanced styling
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Amount',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.color.onSurface,
                  ),
                ),
                Text(
                  '\$${calculatePrice.totalAmount.toStringAsFixed(2)}',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.color.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: context.color.primary,
                size: 18.w,
              ),
              SizedBox(width: 8.w),
              Text(
                'Booking Details',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.color.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildInfoRow(context, 'Booking Type', calculatePrice.bookingType.toUpperCase()),
          SizedBox(height: 8.h),
          _buildInfoRow(context, 'Total Hours', '${calculatePrice.totalHours}'),
          SizedBox(height: 8.h),
          _buildInfoRow(context, 'Valid Until', calculatePrice.validUntil.toString().split('.')[0]),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.color.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.color.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    String amount, {
    bool isTotal = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
                color: isTotal ? context.color.onSurface : context.color.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            amount,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isTotal ? context.color.primary : context.color.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}