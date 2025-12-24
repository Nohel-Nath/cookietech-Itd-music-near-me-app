class ReviewResponse {
  final String id;
  final int rating;
  final String reviewText;
  final String reviewerName;
  final String createdAt;
  final String listingTitle;

  const ReviewResponse({
    required this.id,
    required this.rating,
    required this.reviewText,
    required this.reviewerName,
    required this.createdAt,
    required this.listingTitle,
  });

  factory ReviewResponse.fromJson(dynamic json) {
    return ReviewResponse(
      id: json['id'] as String? ?? '',
      rating: json['rating'] as int? ?? 0,
      reviewText: json['review_text'] as String? ?? '',
      reviewerName: json['reviewer_name'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      listingTitle: json['listing_title'] as String? ?? '',
    );
  }
}
