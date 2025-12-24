import 'package:music_near_me/app/data/datasource/remote/reviews_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/listing_reviews_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/create_review_request.dart';
import 'package:music_near_me/app/data/mappers/reviews_response_mapper.dart';
import 'package:music_near_me/app/domain/model/listings_reviews.dart';
import 'package:music_near_me/app/domain/model/created_review.dart';
import 'package:music_near_me/app/domain/repository/reviews_repository.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
  final ReviewsRemoteDatasource _remoteDatasource;

  ReviewsRepositoryImpl(this._remoteDatasource);

  @override
  Future<ListingsReviews> getListingReviews(String listingId, String reviewType) async {
    final request = ListingReviewsRequest(
      listingId: listingId,
      reviewType: reviewType,
    );
    final response = await _remoteDatasource.getListingReviews(request);
    return response.toDomain();
  }

  @override
  Future<CreatedReview> createReview(String bookingId, int rating, String reviewText) async {
    final request = CreateReviewRequest(
      bookingId: bookingId,
      rating: rating,
      reviewText: reviewText,
    );
    final response = await _remoteDatasource.createReview(request);
    return response.toDomain();
  }
}
