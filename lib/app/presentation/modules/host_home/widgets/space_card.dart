import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HostSpaceCard extends StatelessWidget {
  final Listing listing;

  const HostSpaceCard({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(AppRoutes.listingDetails.name, extra: listing);
      },
      child: Container(
        width: 220.w,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: darkGrey.withValues(alpha: 0.1), width: 1),
          boxShadow: [
            BoxShadow(
              color: darkGrey.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildImageSection(context, height: 120.h),
            SizedBox(height: 12.h),
            _buildTitleAndPrice(context),
            Divider(height: 24, color: darkGrey.withValues(alpha: 0.2)),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(
    BuildContext context, {
    double? width,
    double? height,
  }) {
    return Stack(
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12.r),
            image: DecorationImage(
              image: NetworkImage(
                Fileutlis.getNetworkImagePath(listing.images[0]),
              ),

              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(top: 8, left: 8, child: _buildRatingBadge(context)),
      ],
    );
  }

  Widget _buildTitleAndPrice(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCategoryChip(context),
              SizedBox(height: 8.h),
              Text(
                listing.title,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        _buildPrice(context),
      ],
    );
  }

  Widget _buildRatingBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 16),
          SizedBox(width: 4.w),
          Text(
            listing.rating.toStringAsFixed(1),
            style: context.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        listing.parkingType,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.color.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPrice(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: context.textTheme.titleMedium?.copyWith(
          color: context.color.primary,
          fontWeight: FontWeight.bold,
        ),
        children: [
          TextSpan(text: '\$${listing.hourlyRate.toStringAsFixed(2)}'),
          TextSpan(
            text: ' /hr',
            style: context.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFooterItem(
          context,
          Icons.access_time_filled,
          '${listing.spaceType}',
          context.color.primary,
        ),
        _buildFooterItem(
          context,
          Icons.directions_car,
          '${listing.totalSpaces} Spots',
          context.color.primary,
        ),
      ],
    );
  }

  Widget _buildFooterItem(
    BuildContext context,
    IconData icon,
    String text,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: 8.w),
        Text(
          text,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
