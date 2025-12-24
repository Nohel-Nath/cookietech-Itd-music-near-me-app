import 'package:music_near_me/app/domain/model/created_review.dart';
import 'package:music_near_me/app/domain/repository/reviews_repository.dart';

class CreateReviewParams {
  final String bookingId;
  final int rating;
  final String reviewText;

  const CreateReviewParams({
    required this.bookingId,
    required this.rating,
    required this.reviewText,
  });
}

class CreateReviewUseCase {
  final ReviewsRepository _reviewsRepository;

  CreateReviewUseCase(this._reviewsRepository);

  Future<CreatedReview> execute(CreateReviewParams params) async {
    return await _reviewsRepository.createReview(
      params.bookingId,
      params.rating,
      params.reviewText,
    );
  }
}
