  
import 'package:music_near_me/app/domain/model/listings_reviews.dart';
import 'package:music_near_me/app/domain/repository/reviews_repository.dart';


/// Parameters for getting listing reviews
class GetListingReviewsParams {
  final String listingId;
  final String reviewType;

  const GetListingReviewsParams({
    required this.listingId,
    required this.reviewType,
  });
}

class GetListingReviewsUseCase {
  final ReviewsRepository _reviewsRepository;

  GetListingReviewsUseCase(this._reviewsRepository);

  /// Execute the use case to get reviews for a listing
  ///
  /// Returns [ListingsReviews] domain model with rating statistics and recent reviews
  /// Throws [NetworkException] if request fails
  Future<ListingsReviews> execute(GetListingReviewsParams params) async {
    return await _reviewsRepository.getListingReviews(
      params.listingId,
      params.reviewType,
    );
  }
}
