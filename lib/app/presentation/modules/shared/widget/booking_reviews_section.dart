import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class BookingReviewsSection extends StatelessWidget {
  final BookingReviews? bookingReviews;
  final bool isLoading;
  final String title;

  const BookingReviewsSection({
    super.key,
    this.bookingReviews,
    this.isLoading = false,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    // Don't show the section if there are no reviews and not loading
    if (!isLoading &&
        (bookingReviews == null || bookingReviews!.reviews.isEmpty)) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),

        // SizedBox(height: 16.h),
        if (isLoading) ...[
          _buildLoadingState(),
        ] else if (bookingReviews != null &&
            bookingReviews!.reviews.isNotEmpty) ...[
          _buildReviewsList(context),
        ],
      ],
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 20.w,
            height: 20.h,
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 12.w),
          Text(
            'Loading reviews...',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsList(BuildContext context) {
    return Column(
      children: [
        // Average rating summary if multiple reviews
        if (bookingReviews!.reviews.length > 1) ...[
          _buildAverageRatingSummary(context),
          SizedBox(height: 16.h),
        ],

        // Individual reviews
        ...bookingReviews!.reviews.asMap().entries.map((entry) {
          final index = entry.key;
          final review = entry.value;
          final isLast = index == bookingReviews!.reviews.length - 1;

          return Column(
            children: [
              _buildReviewCard(context, review),
              if (!isLast) SizedBox(height: 12.h),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildAverageRatingSummary(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.color.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.star, color: Colors.amber, size: 20.sp),
          SizedBox(width: 8.w),
          Text(
            '${bookingReviews!.averageRating.toStringAsFixed(1)} average rating',
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            '(${bookingReviews!.total} review${bookingReviews!.total == 1 ? '' : 's'})',
            style: context.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context, BookingReview review) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reviewer info and rating
          Row(
            children: [
              // Reviewer avatar
              CircleAvatar(
                radius: 20.r,
                backgroundColor: Colors.grey.shade300,
                child: Text(
                  review.reviewerName.isNotEmpty
                      ? review.reviewerName[0].toUpperCase()
                      : '?',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.reviewerName.isNotEmpty
                          ? review.reviewerName
                          : 'Anonymous',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        // Star rating
                        ...List.generate(5, (index) {
                          return Icon(
                            index < review.rating
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 16.sp,
                          );
                        }),
                        SizedBox(width: 8.w),
                        Text(
                          _formatReviewDate(review.createdAt),
                          style: context.textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Review text
          if (review.reviewText.isNotEmpty) ...[
            SizedBox(height: 16.h),
            Text(
              review.reviewText,
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade800,
                height: 1.4,
              ),
            ),
          ],

          // Review type badge
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: _getReviewTypeColor(
                review.reviewType,
              ).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Text(
              _getReviewTypeLabel(review.reviewType),
              style: context.textTheme.bodySmall?.copyWith(
                color: _getReviewTypeColor(review.reviewType),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatReviewDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return '${date.day}/${date.month}/${date.year}';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  Color _getReviewTypeColor(ReviewType reviewType) {
    switch (reviewType) {
      case ReviewType.renterToHost:
        return Colors.blue;
      case ReviewType.hostToRenter:
        return Colors.green;
    }
  }

  String _getReviewTypeLabel(ReviewType reviewType) {
    switch (reviewType) {
      case ReviewType.renterToHost:
        return 'Driver Review';
      case ReviewType.hostToRenter:
        return 'Host Review';
    }
  }
}
