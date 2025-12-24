import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/create_review_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/listing_reviews_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/create_review_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/listing_reviews_response.dart';

abstract class ReviewsRemoteDatasource {
  /// Get reviews for a specific listing
  ///
  /// Returns [ListingsReviewsResponse] containing reviews with rating statistics
  /// Throws [NetworkException] if request fails
  Future<ListingsReviewsResponse> getListingReviews(
    ListingReviewsRequest request,
  );

  /// Create a new review for a booking
  ///
  /// Returns [CreateReviewResponse] containing the created review data
  /// Throws [NetworkException] if request fails
  Future<CreateReviewResponse> createReview(CreateReviewRequest request);
}

class ReviewsRemoteDatasourceImpl extends BaseDatasourceImpl
    implements ReviewsRemoteDatasource {
  @override
  Future<ListingsReviewsResponse> getListingReviews(
    ListingReviewsRequest request,
  ) async {
    return await client.get<ListingsReviewsResponse>(
      ApiRoutes.reviews.listingReviews,
      queryParameters: request.toJson(),
      parser: (data) => ListingsReviewsResponse.fromJson(data),
    );
  }

  @override
  Future<CreateReviewResponse> createReview(CreateReviewRequest request) async {
    return await client.post<CreateReviewResponse>(
      ApiRoutes.reviews.createReview,
      data: request.toJson(),
      parser: (data) => CreateReviewResponse.fromJson(data),
    );
  }
}
