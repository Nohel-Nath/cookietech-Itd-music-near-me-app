import 'dart:io';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_images_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingImagesStep extends StatefulWidget {
  final ListingImagesViewModel viewModel;
  final VoidCallback? onNext;
  final void Function(List<File> images)? onSave;

  const ListingImagesStep({
    super.key,
    required this.viewModel,
    this.onNext,
    this.onSave,
  });

  @override
  State<ListingImagesStep> createState() => _ListingImagesStepState();
}

class _ListingImagesStepState extends State<ListingImagesStep> {
  bool _showValidation = false;

  @override
  void initState() {
    super.initState();
    // Listen to validation signals
    widget.viewModel.nextSignal.addListener(_onValidateRequested);
  }

  @override
  void dispose() {
    widget.viewModel.nextSignal.removeListener(_onValidateRequested);
    super.dispose();
  }

  void _onValidateRequested() {
    setState(() {
      _showValidation = true;
    });
    _validateAndSubmit();
  }

  bool _validateAndSubmit() {
    if (widget.viewModel.isValid) {
      widget.onSave?.call(widget.viewModel.currentImages);
      widget.onNext?.call();
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: dimen_8.h),

          const AddParkingStepHeader(
            title: 'Almost there, Add how your parking looks like?',
            description:
                'Add up to ${ListingImagesViewModel.minRequiredImages} photos to stand out',
          ),

          SizedBox(height: dimen_24.h),

          // Images Section
          MultiStateBuilder(
            states: [
              widget.viewModel.imagesState,
              widget.viewModel.prePopulatedImageUrlsState,
            ],
            builder: (context, _, __) {
              final images = widget.viewModel.images;
              final prePopulatedImages = widget.viewModel.prePopulatedImageUrls;

              if (images.isEmpty && prePopulatedImages.isEmpty) {
                return _buildEmptyState();
              } else {
                return _buildImagesGrid(images, prePopulatedImages);
              }
            },
          ),

          // Validation message
          if (_showValidation && !widget.viewModel.hasMinimumImages)
            Padding(
              padding: EdgeInsets.only(top: dimen_16.h),
              child: Text(
                'Please add at least ${ListingImagesViewModel.minRequiredImages} images',
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.color.error,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      height: 200.h,
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(dimen_12.r),
          onTap: () => _showImageSourceDialog(),
          child: CustomPaint(
            painter: DashedBorderPainter(
              color: grey,
              strokeWidth: 1.5,
              dashLength: 8.0,
              dashSpace: 6.0,
              borderRadius: dimen_12.r,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(dimen_24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 48.sp, color: context.color.primary),
                  SizedBox(height: dimen_16.h),
                  Text(
                    'Add Images',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.color.primary,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  Text(
                    'Keep it clear and relevant—drivers will see them.',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: fontColorDarkGrey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagesGrid(List<File> images, List<String> prePopulatedImages) {
    final totalImages = images.length + prePopulatedImages.length;

    return Column(
      children: [
        // Images Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: dimen_12.w,
            mainAxisSpacing: dimen_12.h,
            childAspectRatio: 1.2,
          ),
          itemCount: totalImages + (widget.viewModel.hasMaximumImages ? 0 : 1),
          itemBuilder: (context, index) {
            if (index < totalImages) {
              // Handle both File images and pre-populated URL images
              if (index < prePopulatedImages.length) {
                // Pre-populated URL image
                return _buildPrePopulatedImageItem(
                  prePopulatedImages[index],
                  index,
                );
              } else {
                // File image (offset by pre-populated count)
                final fileIndex = index - prePopulatedImages.length;
                return _buildImageItem(images[fileIndex], index);
              }
            } else {
              return _buildAddMoreButton();
            }
          },
        ),

        SizedBox(height: dimen_16.h),

        // Add more photos text
        if (!widget.viewModel.hasMaximumImages)
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'Added ${widget.viewModel.totalImageCount}/${ListingImagesViewModel.maxAllowedImages} photo${widget.viewModel.remainingImageSlots == 1 ? '' : 's'}',
              style: context.textTheme.bodyMedium?.copyWith(
                color: fontColorDarkGrey,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildImageItem(File imageFile, int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(dimen_12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(dimen_12.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(imageFile, fit: BoxFit.cover),
            Positioned(
              top: dimen_8.h,
              right: dimen_8.w,
              child: GestureDetector(
                onTap: () => widget.viewModel.removeImage(index),
                child: Container(
                  padding: EdgeInsets.all(dimen_4.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 16.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrePopulatedImageItem(String imageUrl, int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(dimen_12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(dimen_12.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              Fileutlis.getNetworkImagePath(imageUrl),
              fit: BoxFit.cover,
            ),

            Positioned(
              top: dimen_8.h,
              right: dimen_8.w,
              child: GestureDetector(
                onTap: () => widget.viewModel.removeImage(index),
                child: Container(
                  padding: EdgeInsets.all(dimen_4.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 16.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMoreButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(dimen_12.r),
        onTap: () => _showImageSourceDialog(),
        child: CustomPaint(
          painter: DashedBorderPainter(
            color: grey,
            strokeWidth: 1.5,
            dashLength: 6.0,
            dashSpace: 4.0,
            borderRadius: dimen_12.r,
          ),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, size: 32.sp, color: context.color.primary),
                SizedBox(height: dimen_8.h),
                Text(
                  'Add Images',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.color.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showImageSourceDialog() {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  widget.viewModel.addImageFromCamera();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  widget.viewModel.addImageFromGallery();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Multiple Photos'),
                onTap: () {
                  Navigator.pop(context);
                  widget.viewModel.addMultipleImagesFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// Reusing the DashedBorderPainter from the previous step
class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double dashSpace;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashSpace,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final halfStroke = strokeWidth / 2;
    final rect = Rect.fromLTWH(
      halfStroke,
      halfStroke,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final path = Path()..addRRect(rrect);

    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    final pathMetrics = path.computeMetrics();
    for (final pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final nextDistance = distance + dashLength;
        final segment = pathMetric.extractPath(
          distance,
          nextDistance > pathMetric.length ? pathMetric.length : nextDistance,
        );
        canvas.drawPath(segment, paint);
        distance = nextDistance + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is DashedBorderPainter &&
        (oldDelegate.color != color ||
            oldDelegate.strokeWidth != strokeWidth ||
            oldDelegate.dashLength != dashLength ||
            oldDelegate.dashSpace != dashSpace ||
            oldDelegate.borderRadius != borderRadius);
  }
}
