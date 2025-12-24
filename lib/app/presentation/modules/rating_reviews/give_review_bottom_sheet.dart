import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/rating_reviews/view_model/rating_reviews_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/draggable_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/secondary_button.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class GiveReviewBottomSheet extends StatefulWidget {
  final String bookingId;
  final String listingTitle;
  final String? driverName; // For host reviewing driver
  final String? driverProfileImage; // For host reviewing driver
  final bool isHostReviewingDriver; // To distinguish review type
  final void Function(String bookingId, int rating, String reviewText) onSubmit;
  final VoidCallback? onSkip;
  final VoidCallback? onCancel;

  const GiveReviewBottomSheet({
    required this.bookingId,
    required this.listingTitle,
    this.driverName,
    this.driverProfileImage,
    this.isHostReviewingDriver = false,
    required this.onSubmit,
    this.onSkip,
    this.onCancel,
    super.key,
  });

  @override
  State<GiveReviewBottomSheet> createState() => _GiveReviewBottomSheetState();
}

class _GiveReviewBottomSheetState extends ScreenState<GiveReviewBottomSheet> {
  final TextEditingController _reviewController = TextEditingController();

  late final RatingReviewsViewModel _viewModel = factoryViewModel(
    () => RatingReviewsViewModel(),
  );

  @override
  @override
  void initState() {
    super.initState();
    _reviewController.addListener(() {
      _viewModel.setReviewText(_reviewController.text);
    });
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _onStarTapped(int rating) {
    _viewModel.setRating(rating);
  }

  void _onSubmit() {
    if (!_viewModel.canSubmit) {
      if (!_viewModel.isValidRating) {
        onError(Exception('Please select a rating'));
        return;
      }
      if (!_viewModel.isValidReview) {
        onError(Exception('Please write a review'));
        return;
      }
      return;
    }

    widget.onSubmit(
      widget.bookingId,
      _viewModel.rating,
      _viewModel.review.trim(),
    );
  }

  void _onSkip() {
    widget.onSkip?.call();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableBottomSheet(
      initialChildSize: 0.9,
      minChildSize: 0.9,
      maxChildSize: 0.95,
      backgroundColor: backgroundColor,
      isDismissible: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    _buildDragHandle(),
                    SizedBox(height: dimen_16.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
                      child: _buildHeader(),
                    ),
                    SizedBox(height: dimen_20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildListingInfo(),
                          SizedBox(height: dimen_24.h),
                          _buildRatingSection(),
                          SizedBox(height: dimen_24.h),
                          _buildReviewTextSection(),
                          SizedBox(height: dimen_20.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _buildActionButtons(),
            SizedBox(
              height: MediaQuery.of(context).viewInsets.bottom > 0
                  ? MediaQuery.of(context).viewInsets.bottom + dimen_8.h
                  : MediaQuery.of(context).padding.bottom > 0
                      ? MediaQuery.of(context).padding.bottom + dimen_8.h
                      : dimen_16.h,
            ),
          ],
        );
      },
    );
  }

  Widget _buildDragHandle() {
    return Container(
      margin: EdgeInsets.only(top: dimen_12.h),
      width: dimen_48.w,
      height: dimen_4.h,
      decoration: BoxDecoration(
        color: outlineColor,
        borderRadius: BorderRadius.circular(dimen_2.r),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Icon(Icons.star_rate_rounded, color: primaryColor, size: dimen_26.w),
        SizedBox(width: dimen_12.w),
        Text(
          'Rate Your Experience',
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: primaryTextColor,
            fontSize: dimen_20.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildListingInfo() {
    if (widget.isHostReviewingDriver) {
      return _buildDriverInfo();
    } else {
      return _buildParkingInfo();
    }
  }

  Widget _buildParkingInfo() {
    return Container(
      padding: EdgeInsets.all(dimen_20.w),
      decoration: BoxDecoration(
        color: lightGrey,
        borderRadius: BorderRadius.circular(dimen_16.r),
        border: Border.all(color: outlineColor, width: dimen_1),
      ),
      child: Row(
        children: [
          Container(
            width: dimen_56.w,
            height: dimen_56.w,
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(dimen_12.r),
              border: Border.all(
                color: primaryColor.withValues(alpha: 0.2),
                width: dimen_1,
              ),
            ),
            child: Icon(
              Icons.local_parking_rounded,
              color: primaryColor,
              size: dimen_26.w,
            ),
          ),
          SizedBox(width: dimen_16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Review for',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: darkGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: dimen_4.h),
                Text(
                  widget.listingTitle,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: primaryTextColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDriverInfo() {
    return Container(
      padding: EdgeInsets.all(dimen_20.w),
      decoration: BoxDecoration(
        color: lightGrey,
        borderRadius: BorderRadius.circular(dimen_16.r),
        border: Border.all(color: outlineColor, width: dimen_1),
      ),
      child: Row(
        children: [
          Container(
            width: dimen_56.w,
            height: dimen_56.w,
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(dimen_12.r),
              border: Border.all(
                color: primaryColor.withValues(alpha: 0.2),
                width: dimen_1,
              ),
            ),
            child:
                widget.driverProfileImage != null
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(dimen_12.r),
                      child: Image.network(
                        widget.driverProfileImage!,
                        width: dimen_56.w,
                        height: dimen_56.w,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.person_rounded,
                            color: primaryColor,
                            size: dimen_26.w,
                          );
                        },
                      ),
                    )
                    : Icon(
                      Icons.person_rounded,
                      color: primaryColor,
                      size: dimen_26.w,
                    ),
          ),
          SizedBox(width: dimen_16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Review for Driver',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: darkGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: dimen_4.h),
                Text(
                  widget.driverName ?? 'Driver',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: primaryTextColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rate your experience',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: primaryTextColor,
          ),
        ),
        SizedBox(height: dimen_8.h),
        Text(
          widget.isHostReviewingDriver
              ? 'How would you rate this driver?'
              : 'How would you rate this parking space?',
          style: context.textTheme.bodyMedium?.copyWith(color: darkGrey),
        ),
        SizedBox(height: dimen_20.h),
        StateBuilder<int>(
          state: _viewModel.selectedRating,
          builder: (context, selectedRating, _) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final rating = index + 1;
                    final isSelected = rating <= selectedRating;
                    return GestureDetector(
                      onTap: () => _onStarTapped(rating),
                      child: Container(
                        padding: EdgeInsets.all(dimen_8.w),
                        child: Icon(
                          isSelected
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          color: isSelected ? Colors.amber : outlineColor,
                          size: dimen_36.w,
                        ),
                      ),
                    );
                  }),
                ),
                if (selectedRating > 0) ...[
                  SizedBox(height: dimen_12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: dimen_16.w,
                      vertical: dimen_8.h,
                    ),
                    decoration: BoxDecoration(
                      color: primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(dimen_20.r),
                    ),
                    child: Text(
                      _viewModel.getRatingText(selectedRating),
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildReviewTextSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Write your review',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: primaryTextColor,
          ),
        ),
        SizedBox(height: dimen_8.h),
        Text(
          widget.isHostReviewingDriver
              ? 'Share your experience with this driver'
              : 'Share your experience to help other drivers',
          style: context.textTheme.bodyMedium?.copyWith(color: darkGrey),
        ),
        SizedBox(height: dimen_16.h),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: outlineColor, width: dimen_1),
            borderRadius: BorderRadius.circular(dimen_12.r),
          ),
          child: TextField(
            controller: _reviewController,
            maxLines: 4,
            maxLength: 500,
            decoration: InputDecoration(
              hintText:
                  widget.isHostReviewingDriver
                      ? 'Tell us about your experience with this driver...'
                      : 'Tell us about your parking experience...',
              hintStyle: context.textTheme.bodyMedium?.copyWith(
                color: darkGrey,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(dimen_12.r),
                borderSide: const BorderSide(
                  color: primaryColor,
                  width: dimen_2,
                ),
              ),
              contentPadding: EdgeInsets.all(dimen_16.w),
              counterText: '',
            ),
            style: context.textTheme.bodyMedium?.copyWith(
              color: primaryTextColor,
            ),
          ),
        ),
        SizedBox(height: dimen_8.h),
        StateBuilder<String>(
          state: _viewModel.reviewText,
          builder: (context, reviewText, _) {
            return Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${_viewModel.characterCount}/500',
                style: context.textTheme.bodySmall?.copyWith(
                  color:
                      _viewModel.isCharacterLimitExceeded
                          ? errorColor
                          : darkGrey,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return MultiStateBuilder(
      states: [_viewModel.selectedRating, _viewModel.reviewText],
      builder: (context, states, _) {
        return Container(
          padding: EdgeInsets.all(dimen_24.w),
          decoration: const BoxDecoration(
            color: backgroundColor,
            border: Border(top: BorderSide(color: outlineColor, width: 0.5)),
          ),
          child: Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  onPressed: _onSkip,
                  padding: EdgeInsets.symmetric(vertical: dimen_16.h),
                  child: Text(
                    'Skip',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: dimen_12.w),
              Expanded(
                child: PrimaryButton(
                  text: 'Submit',
                  onPressed: _viewModel.canSubmit ? _onSubmit : null,
                  enabled: _viewModel.canSubmit,
                  padding: EdgeInsets.symmetric(vertical: dimen_16.h),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
