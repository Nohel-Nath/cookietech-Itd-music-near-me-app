  
import 'package:music_near_me/app/presentation/modules/listing_details/widget/shimmer_widget.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
  

  
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsHeader extends StatefulWidget {
  final List<String> images;
  final VoidCallback? onShare;

  const DetailsHeader({
    super.key,
    required this.images,
    this.onShare,
  });

  @override
  State<DetailsHeader> createState() => _DetailsHeaderState();
}

class _DetailsHeaderState extends State<DetailsHeader> {
  int _currentImageIndex = 0;
  final Set<int> _loadedImages = <int>{};

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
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
              image: NetworkImage(widget.images[_currentImageIndex]),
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
        // // Share and favorite buttons
        // Positioned(
        //   top: 50.h,
        //   right: 16.w,
        //   child: Row(
        //     children: [
        //       CircleIconButton(
        //         icon: Icons.share,
        //         onPressed: widget.onShare ?? () {
        //           // Handle share
        //         },
        //       ),
        //     ],
        //   ),
        // ),
        // Image gallery indicators
        if (widget.images.length > 1)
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
                  colors: [
                    Colors.black,
                    Colors.transparent,
                  ],
                ),
              ),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: dimen_7.w, right: dimen_7.w, bottom: dimen_7.h),
                physics: const BouncingScrollPhysics(),
                itemCount: widget.images.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => setState(() => _currentImageIndex = index),
                    child: Container(
                      width: 50.w,
                      height: 50.h,
                      margin: EdgeInsets.only(right: dimen_4_5.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(dimen_7.r),
                        border: Border.all(
                          color: _currentImageIndex == index ? Colors.white : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(dimen_7.r),
                        child: Image.network(
                          widget.images[index],
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              _loadedImages.add(index);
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


  Widget _buildEmptyHeader(BuildContext context) {
    return Container(
      height: (328 / 375) * MediaQuery.of(context).size.width,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
      ),
      child: Stack(
        children: [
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
                  onPressed: widget.onShare ?? () {
                    // Handle share
                  },
                ),
              ],
            ),
          ),
          // Empty state content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.photo_library_outlined,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerPlaceholder() {
    return ShimmerWidget(
      child: Container(
        width: 50.w,
        height: 50.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(dimen_7.r),
        ),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: 50.w,
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(dimen_7.r),
      ),
      child: Icon(
        Icons.error_outline,
        color: Colors.grey.shade600,
        size: 20.w,
      ),
    );
  }
}
