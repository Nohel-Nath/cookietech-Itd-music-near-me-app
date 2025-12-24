import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsBasicInfo extends StatelessWidget {
  final String category;
  final double rating;
  final int reviewCount;
  final String title;
  final String address;
  final bool showSendButton;
  final bool showPadding;

  const DetailsBasicInfo({
    super.key,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.title,
    required this.address,
    this.showSendButton = true,
    this.showPadding = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: showPadding ? EdgeInsets.all(16.w) : EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: context.color.surfaceDim,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: context.color.primary,
                    width: 1,
                  ),
                ),
                child: Text(
                  category,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.color.primary,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.star, color: Colors.amber, size: 20),
              SizedBox(width: 4.w),
              Text(
                '${rating.toStringAsFixed(1)} ($reviewCount reviews)',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.color.tertiary,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      address,
                      style: context.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
