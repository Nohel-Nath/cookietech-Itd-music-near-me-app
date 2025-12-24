import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/listing_details/widget/shimmer_widget.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingHeader extends StatefulWidget {
  final Listing listing;

  const ListingHeader({super.key, required this.listing});

  @override
  State<ListingHeader> createState() => _ListingHeaderState();
}

class _ListingHeaderState extends State<ListingHeader> {
  int _currentImageIndex = 0;
  final Set<int> _loadedImages = <int>{};

  @override
  Widget build(BuildContext context) {
    if (widget.listing.images.isEmpty) {
      return _buildEmptyHeader(context);
    }

    return Stack(
      children: [
        Container(
          height: (328 / 375) * MediaQuery.of(context).size.width,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            image: DecorationImage(
              image: NetworkImage(
                Fileutlis.getNetworkImagePath(
                  widget.listing.images[_currentImageIndex],
                ),
              ),

              fit: BoxFit.cover,
            ),
          ),
        ),
        // Back button
        Positioned(
          top: 50.h,
          left: 16.w,
          child: CircleIconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        // Share and favorite buttons
        Positioned(
          top: 50.h,
          right: 16.w,
          child: Row(
            children: [
              CircleIconButton(
                icon: Icons.share,
                onPressed: () {
                  // Handle share
                },
              ),
              SizedBox(width: 8.w),
              CircleIconButton(
                icon: Icons.favorite_border,
                iconColor: Colors.black,
                onPressed: () {
                  // Handle favorite toggle
                },
              ),
            ],
          ),
        ),
        // Image gallery indicators
        if (widget.listing.images.length > 1)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 57.h, // 50h for list + 7h for bottom padding
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black, Colors.transparent],
                ),
              ),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(
                  left: dimen_7.w,
                  right: dimen_7.w,
                  bottom: dimen_7.h,
                ),
                physics: const BouncingScrollPhysics(),
                itemCount: widget.listing.images.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => setState(() => _currentImageIndex = index),
                    child: Container(
                      width: dimen_50.w,
                      height: dimen_50.h,
                      margin: EdgeInsets.only(right: dimen_4_5.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(dimen_6.r),
                        border: Border.all(
                          color: _currentImageIndex == index
                              ? Colors.white
                              : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(dimen_6.r),
                        child: _loadedImages.contains(index)
                            ? Image.network(
                                Fileutlis.getNetworkImagePath(
                                  widget.listing.images[index],
                                ),

                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return _buildErrorPlaceholder();
                                },
                              )
                            : Image.network(
                                Fileutlis.getNetworkImagePath(
                                  widget.listing.images[index],
                                ),

                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) {
                                    // Mark as loaded once image is fully loaded
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                          if (mounted) {
                                            setState(() {
                                              _loadedImages.add(index);
                                            });
                                          }
                                        });
                                    return child;
                                  }
                                  return _buildShimmerPlaceholder();
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return _buildErrorPlaceholder();
                                },
                              ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildShimmerPlaceholder() {
    return ShimmerWidget(
      baseColor: Colors.grey.shade400,
      highlightColor: Colors.white,
      child: Container(
        width: dimen_50.w,
        height: dimen_50.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(dimen_6.r),
        ),
        child: const Center(
          child: Icon(Icons.image, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: dimen_50.w,
      height: dimen_50.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(dimen_6.r),
      ),
      child: Icon(Icons.error_outline, color: Colors.grey.shade400, size: 20),
    );
  }

  Widget _buildEmptyHeader(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: (328 / 375) * MediaQuery.of(context).size.width,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(dimen_16.r),
              bottomRight: Radius.circular(dimen_16.r),
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_not_supported_outlined,
                  size: dimen_64.sp,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: dimen_16.h),
                Text(
                  'No Images Available',
                  style: context.textTheme.titleLarge?.copyWith(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: dimen_8.h),
                Text(
                  'This listing doesn\'t have any images yet.',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        // Back button
        Positioned(
          top: dimen_50.h,
          left: dimen_16.w,
          child: CircleIconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        // Share and favorite buttons
        Positioned(
          top: dimen_50.h,
          right: dimen_16.w,
          child: Row(
            children: [
              CircleIconButton(
                icon: Icons.share,
                onPressed: () {
                  // Handle share
                },
              ),
              SizedBox(width: dimen_8.w),
              CircleIconButton(
                icon: Icons.favorite_border,
                iconColor: Colors.black,
                onPressed: () {
                  // Handle favorite toggle
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
