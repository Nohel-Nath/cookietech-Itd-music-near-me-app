
import 'package:music_near_me/app/data/datasource/remote/model/response/listing_reviews_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/review_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/create_review_response.dart';
import 'package:music_near_me/app/domain/model/listings_reviews.dart';
import 'package:music_near_me/app/domain/model/created_review.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
  


extension ListingsReviewsResponseMapper on ListingsReviewsResponse {
  ListingsReviews toDomain() {
    return ListingsReviews(
      totalReviews: totalReviews,
      averageRating: averageRating,
      minRating: minRating,
      maxRating: maxRating,
      ratingDistribution: ratingDistribution,
      recentReviews: recentReviews.map((review) => review.toDomain()).toList(),
    );
  }
}

extension ReviewResponseMapper on ReviewResponse {
  ReviewSummary toDomain() {
    return ReviewSummary(
      id: id,
      rating: rating,
      reviewText: reviewText,
      reviewerName: reviewerName,
      createdAt: createdAt,
      listingTitle: listingTitle,
    );
  }
}

extension CreateReviewResponseMapper on CreateReviewResponse {
  CreatedReview toDomain() {
    return CreatedReview(
      success: success,
      message: message,
      review: review.toDomain(),
    );
  }
}

extension ReviewDataMapper on ReviewData {
  BookingReview toDomain() {
    return BookingReview(
      id: id,
      bookingId: bookingId,
      listingId: listingId,
      reviewerId: reviewerId,
      rating: rating,
      reviewText: reviewText,
      reviewType: ReviewType.fromString(reviewType),
      createdAt: DateTime.parse(createdAt),
      reviewerName: '', // Not provided in create response, would need separate call
    );
  }
}
