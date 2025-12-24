
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ListingBasicInfo extends StatelessWidget {
  final Listing listing;
  final bool showSendButton;
  final bool showPadding;

  const ListingBasicInfo({
    super.key,
    required this.listing,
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
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  listing.parkingType,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.color.primary,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.star, color: Colors.amber, size: 20),
              SizedBox(width: 4.w),
              Text(
                '${listing.rating.toStringAsFixed(1)} (${listing.reviewCount} reviews)',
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
                      listing.title,
                      style: context.textTheme.headlineSmall,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      _buildAddress(),
                      style: context.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              if (showSendButton) ...[
                SizedBox(width: 16.w),
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: context.color.primary,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                      AppAssets.icSend,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _buildAddress() {
    final parts = <String>[];
    if (listing.addressLine1.isNotEmpty) parts.add(listing.addressLine1);
    if (listing.city.isNotEmpty) parts.add(listing.city);
    if (listing.state.isNotEmpty) parts.add(listing.state);
    if (listing.postalCode.isNotEmpty) parts.add(listing.postalCode);
    
    return parts.isEmpty ? 'Location not specified' : parts.join(', ');
  }
}
