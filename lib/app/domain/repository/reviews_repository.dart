import 'package:music_near_me/app/domain/model/listings_reviews.dart';
import 'package:music_near_me/app/domain/model/created_review.dart';

abstract class ReviewsRepository {
  /// Get reviews for a specific listing
  ///
  /// Returns [ListingsReviews] domain model with rating statistics and recent reviews
  /// Throws [NetworkException] if request fails
  Future<ListingsReviews> getListingReviews(
    String listingId,
    String reviewType,
  );

  /// Create a new review for a booking
  ///
  /// Returns [CreatedReview] domain model containing success status and created review
  /// Throws [NetworkException] if request fails
  Future<CreatedReview> createReview(
    String bookingId,
    int rating,
    String reviewText,
  );
}
