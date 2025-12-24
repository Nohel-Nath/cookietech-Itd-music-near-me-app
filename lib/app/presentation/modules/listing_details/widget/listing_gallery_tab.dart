
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingGalleryTab extends StatelessWidget {
  final Listing listing;

  const ListingGalleryTab({
    super.key,
    required this.listing,
  });

  @override
  Widget build(BuildContext context) {
    if (listing.images.isEmpty) {
      return _buildEmptyState(context);
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(dimen_16.w),
      child: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: dimen_16.w,
              mainAxisSpacing: dimen_16.h,
              childAspectRatio: 1,
            ),
            itemCount: listing.images.length,
            itemBuilder: (context, index) {
              return _buildImageItem(context, listing.images[index]);
            },
          ),
          SizedBox(height: dimen_100.h), // Extra space at bottom for better scrolling
        ],
      ),
    );
  }

  Widget _buildImageItem(BuildContext context, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(dimen_12.r),
        image: DecorationImage(

          image: NetworkImage(Fileutlis.getNetworkImagePath(imageUrl)),
  
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(dimen_12.r),
          border: Border.all(
            color: context.color.surfaceDim.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo_library_outlined, size: dimen_64.sp, color: Colors.grey.shade400),
          SizedBox(height: dimen_16.h),
          Text(
            'No images available',
            style: context.textTheme.titleLarge?.copyWith(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: dimen_8.h),
          Text(
            'This listing doesn\'t have any images yet.',
            style: context.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
