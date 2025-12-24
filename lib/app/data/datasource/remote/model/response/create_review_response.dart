class CreateReviewResponse {
  final bool success;
  final String message;
  final ReviewData review;

  const CreateReviewResponse({
    required this.success,
    required this.message,
    required this.review,
  });

  factory CreateReviewResponse.fromJson(dynamic json) {
    return CreateReviewResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      review: ReviewData.fromJson(json['review']),
    );
  }
}

class ReviewData {
  final int rating;
  final String reviewText;
  final String reviewType;
  final String id;
  final String bookingId;
  final String reviewerId;
  final String revieweeId;
  final String listingId;
  final String createdAt;
  final String? updatedAt;

  const ReviewData({
    required this.rating,
    required this.reviewText,
    required this.reviewType,
    required this.id,
    required this.bookingId,
    required this.reviewerId,
    required this.revieweeId,
    required this.listingId,
    required this.createdAt,
    this.updatedAt,
  });

  factory ReviewData.fromJson(dynamic json) {
    return ReviewData(
      rating: json['rating'] as int? ?? 0,
      reviewText: json['review_text'] as String? ?? '',
      reviewType: json['review_type'] as String? ?? '',
      id: json['id'] as String? ?? '',
      bookingId: json['booking_id'] as String? ?? '',
      reviewerId: json['reviewer_id'] as String? ?? '',
      revieweeId: json['reviewee_id'] as String? ?? '',
      listingId: json['listing_id'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String?,
    );
  }
}
