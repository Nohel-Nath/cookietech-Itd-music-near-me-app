class CreateReviewRequest {
  final String bookingId;
  final int rating;
  final String reviewText;

  const CreateReviewRequest({
    required this.bookingId,
    required this.rating,
    required this.reviewText,
  });

  Map<String, dynamic> toJson() {
    return {
      'booking_id': bookingId,
      'rating': rating,
      'review_text': reviewText,
    };
  }
}
