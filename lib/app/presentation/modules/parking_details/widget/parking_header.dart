
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/shimmer_widget.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ParkingHeader extends StatefulWidget {
  final Listing listing;
  final List<String> galleryImages;

  const ParkingHeader({
    super.key,
    required this.listing,
    required this.galleryImages,
  });

  @override
  State<ParkingHeader> createState() => _ParkingHeaderState();
}

class _ParkingHeaderState extends State<ParkingHeader> {
  int _currentImageIndex = 0;
  final Set<int> _loadedImages = <int>{};

  @override
  Widget build(BuildContext context) {
    // Handle empty gallery images
    if (widget.galleryImages.isEmpty) {
      return Stack(
        children: [
          Container(
            height: (328 / 375) * MediaQuery.of(context).size.width,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
            ),
            child: const Center(
              child: Icon(
                Icons.image,
                size: 64,
                color: Colors.grey,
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
                icon: Icons.favorite_border, // TODO: Add isFavorite field to Listing model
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

    // Handle normal gallery with images
    return Stack(
      children: [
        Container(
          height: (328 / 375) * MediaQuery.of(context).size.width,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(widget.galleryImages[_currentImageIndex]),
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
                icon: Icons.favorite_border, // TODO: Add isFavorite field to Listing model
                iconColor: Colors.black,
                onPressed: () {
                  // Handle favorite toggle
                },
              ),
            ],
          ),
        ),
        // Image gallery indicators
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
              padding: EdgeInsets.only(left: 7.w, right: 7.w, bottom: 7.h),
              physics: const BouncingScrollPhysics(),
              itemCount: widget.galleryImages.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => setState(() => _currentImageIndex = index),
                  child: Container(
                    width: 50.w,
                    height: 50.h,
                    margin: EdgeInsets.only(right: 4.5.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: _currentImageIndex == index 
                            ? Colors.white 
                            : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6.r),
                      child: _loadedImages.contains(index)
                          ? Image.network(
                              widget.galleryImages[index],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return _buildErrorPlaceholder();
                              },
                            )
                          : Image.network(
                              widget.galleryImages[index],
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) {
                                  // Mark as loaded once image is fully loaded
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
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
        width: 50.w,
        height: 50.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: const Center(
          child: Icon(
            Icons.image,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: 50.w,
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Icon(
        Icons.error_outline,
        color: Colors.grey.shade400,
        size: 20,
      ),
    );
  }
}
