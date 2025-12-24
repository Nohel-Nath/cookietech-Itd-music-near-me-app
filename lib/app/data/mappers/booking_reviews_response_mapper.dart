import 'package:music_near_me/app/data/datasource/remote/model/response/booking_reviews_response.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';



extension BookingReviewResponseMapper on BookingReviewResponse {
  /// Maps a [BookingReviewResponse] (DTO) to the Domain [BookingReview] entity.
  BookingReview toBookingReview() {
    return BookingReview(
      id: id ?? '',
      bookingId: bookingId ?? '',
      listingId: listingId ?? '',
      reviewerId: reviewerId ?? '',
      rating: rating ?? 0,
      reviewText: reviewText ?? '',
      reviewType: _parseReviewType(reviewType ?? ''),

      createdAt: DateTimeutlis.utcStringToLocal(createdAt),

      reviewerName: reviewerName ?? '',
    );
  }

  /// Maps string review type to ReviewType enum
  ReviewType _parseReviewType(String type) {
    switch (type.toLowerCase()) {
      case 'renter_to_host':
        return ReviewType.renterToHost;
      case 'host_to_renter':
        return ReviewType.hostToRenter;
      default:
        return ReviewType.renterToHost;
    }
  }
}

extension CanReviewResponseMapper on CanReviewResponse {
  /// Maps a [CanReviewResponse] (DTO) to the Domain [CanReview] entity.
  CanReview toCanReview() {
    return CanReview(
      canReviewHost: canReviewHost ?? false,
      canReviewRenter: canReviewRenter ?? false,
    );
  }
}

extension BookingReviewsResponseMapper on BookingReviewsResponse {
  /// Maps a [BookingReviewsResponse] (DTO) to the Domain [BookingReviews] entity.
  BookingReviews toBookingReviews() {
    return BookingReviews(
      bookingId: bookingId ?? '',
      reviews: reviews.map((review) => review.toBookingReview()).toList(),
      total: total ?? 0,
      averageRating: averageRating ?? 0.0,
      bookingStatus: bookingStatus ?? '',
      canReview: canReview?.toCanReview() ?? const CanReview(canReviewHost: false, canReviewRenter: false),
    );
  }
}
