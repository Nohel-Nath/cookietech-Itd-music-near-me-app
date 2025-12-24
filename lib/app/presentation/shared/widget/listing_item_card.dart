
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingItemCard extends StatelessWidget {
  final Listing listing;

  const ListingItemCard({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImageSection(context, width: 100.w, height: 100.h),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status badge and rating row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildRating(context),
                        _buildStatusBadge(context),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Colors.grey.shade600,
                          size: 16,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            _getLocationString(),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    _buildPrice(context),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(child: _buildFooter(context)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, {double? width, double? height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
        image: listing.images.isNotEmpty 
            ? DecorationImage(

                image: NetworkImage(Fileutlis.getNetworkImagePath(listing.images.first)),

                fit: BoxFit.cover,
              )
            : null,
      ),
      child: listing.images.isEmpty
          ? Center(
              child: Icon(
                Icons.image,
                color: Colors.grey.shade400,
                size: 40.sp,
              ),
            )
          : null,
    );
  }

  Widget _buildRating(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 18),
        SizedBox(width: 4.w),
        Text(
          listing.rating.toStringAsFixed(1),
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    final status = _getListingStatus();
    final statusConfig = _getStatusConfig(status);
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: statusConfig['color'] as Color,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: statusConfig['borderColor'] as Color,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusConfig['icon'] as IconData,
            size: 12.sp,
            color: statusConfig['textColor'] as Color,
          ),
          SizedBox(width: 4.w),
          Text(
            statusConfig['text'] as String,
            style: context.textTheme.bodySmall?.copyWith(
              color: statusConfig['textColor'] as Color,
              fontWeight: FontWeight.w600,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildFavoriteButton(BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.symmetric(horizontal: dimen_6.w, vertical: dimen_6.h),
  //     decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
  //     child: Icon(
  //       parking.isFavorite ? Icons.favorite : Icons.favorite_border,
  //       color: parking.isFavorite ? Colors.red : Colors.grey.shade600,
  //       size: dimen_20.sp,
  //     ),
  //   );
  // }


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
            style: context.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        _buildFooterItem(
          context,
          Icons.garage,
          listing.spaceType,
        ),
        _buildFooterItem(
          context,
          Icons.directions_car,
          '${listing.totalSpaces} Spots',
        ),
      ],
    );
  }

  Widget _buildFooterItem(
    BuildContext context,
    IconData icon,
    String text,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(
          color: context.color.tertiary.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon, 
            color: context.color.tertiary,
            size: 12.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            text,
            style: context.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.color.tertiary,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods
  String _getLocationString() {
    final parts = <String>[];
    if (listing.city.isNotEmpty) parts.add(listing.city);
    if (listing.state.isNotEmpty) parts.add(listing.state);
    if (listing.country.isNotEmpty) parts.add(listing.country);
    
    return parts.isNotEmpty ? parts.join(', ') : 'N/A';
  }

  String _getListingStatus() {
    // Use the status from the listing model directly
    return listing.status;
  }

  Map<String, dynamic> _getStatusConfig(String status) {
    switch (status) {
      case 'new':
        return {
          'text': 'New',
          'icon': Icons.fiber_new,
          'color': Colors.blue.shade50,
          'borderColor': Colors.blue.shade200,
          'textColor': Colors.blue.shade700,
        };
      case 'active':
        return {
          'text': 'Active',
          'icon': Icons.check_circle,
          'color': Colors.green.shade50,
          'borderColor': Colors.green.shade200,
          'textColor': Colors.green.shade700,
        };
      case 'draft':
        return {
          'text': 'Draft',
          'icon': Icons.edit,
          'color': Colors.orange.shade50,
          'borderColor': Colors.orange.shade200,
          'textColor': Colors.orange.shade700,
        };
      case 'inactive':
        return {
          'text': 'Inactive',
          'icon': Icons.pause_circle,
          'color': Colors.grey.shade50,
          'borderColor': Colors.grey.shade300,
          'textColor': Colors.grey.shade600,
        };
      default:
        return {
          'text': 'Active',
          'icon': Icons.check_circle,
          'color': Colors.green.shade50,
          'borderColor': Colors.green.shade200,
          'textColor': Colors.green.shade700,
        };
    }
  }
}
