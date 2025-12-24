
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerticalParkingItemCard extends StatelessWidget {
  final Listing parking;
  final VoidCallback? onTap;
  final PlaceEntity? location;

  const VerticalParkingItemCard({
    super.key,
    required this.parking,
    this.location,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220.w,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildImageSection(context, height: 120.h),
            SizedBox(height: 12.h),
            _buildTitleAndPrice(context),
            SizedBox(height: 12.h),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context,
      {double? width, double? height}) {
    return Stack(
      children: [
        Container(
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
            image: DecorationImage(

              image: NetworkImage(Fileutlis.getNetworkImagePath(parking.images[0])),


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
              // Price moved to where category was
              _buildPrice(context),
              SizedBox(height: 8.h),
              Text(
                parking.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4.h),
              // Address added below title
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.grey.shade600,
                    size: 14.sp,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      parking.getFormattedAddress(),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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
            parking.rating.toStringAsFixed(1),
            style:
                context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }



  Widget _buildPrice(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: context.textTheme.titleMedium?.copyWith(
            color: context.color.primary, fontWeight: FontWeight.bold),
        children: [
          TextSpan(text: '\$${parking.hourlyRate.toStringAsFixed(2)}'),
          TextSpan(
            text: ' /hr',
            style: context.textTheme.bodySmall
                ?.copyWith(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 6.w,
      runSpacing: 6.h,
      children: [
        // _buildFooterItem(
        //   context,
        //   Icons.local_parking,
        //   parking.parkingType,
        //   context.color.primary,
        // ),
        _buildFooterItem(
          context,
          Icons.directions,
          _getDistanceText(),
          context.color.tertiary,
        ),
        _buildFooterItem(
          context,
          Icons.directions_car,
          '${parking.totalSpaces} Spots',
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
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.color.tertiary.withValues(alpha: 0.08),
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

  /// Calculates and returns the formatted distance text
  String _getDistanceText() {
    // If location is null or coordinates are invalid, return default text
    if (location == null || 
        location!.lat == null || 
        location!.lng == null) {
      return 'Distance N/A';
    }

    // Use the listing's built-in distance calculation method
    return parking.getDistanceFrom(location!.lat!, location!.lng!);
  }
}
