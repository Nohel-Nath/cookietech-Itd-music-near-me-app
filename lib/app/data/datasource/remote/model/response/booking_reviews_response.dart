class BookingReviewResponse {
  final String? id;
  final String? bookingId;
  final String? listingId;
  final String? reviewerId;
  final int? rating;
  final String? reviewText;
  final String? reviewType;
  final String? createdAt;
  final String? reviewerName;

  const BookingReviewResponse({
    this.id,
    this.bookingId,
    this.listingId,
    this.reviewerId,
    this.rating,
    this.reviewText,
    this.reviewType,
    this.createdAt,
    this.reviewerName,
  });

  factory BookingReviewResponse.fromJson(dynamic json) {
    return BookingReviewResponse(
      id: json['id'] as String?,
      bookingId: json['booking_id'] as String?,
      listingId: json['listing_id'] as String?,
      reviewerId: json['reviewer_id'] as String?,
      rating: json['rating'] as int?,
      reviewText: json['review_text'] as String?,
      reviewType: json['review_type'] as String?,
      createdAt: json['created_at'] as String?,
      reviewerName: json['reviewer_name'] as String?,
    );
  }

  @override
  String toString() {
    return 'BookingReviewResponse(id: $id, rating: $rating, reviewType: $reviewType)';
  }
}

class CanReviewResponse {
  final bool? canReviewHost;
  final bool? canReviewRenter;

  const CanReviewResponse({
    this.canReviewHost,
    this.canReviewRenter,
  });

  factory CanReviewResponse.fromJson(dynamic json) {
    return CanReviewResponse(
      canReviewHost: json['can_review_host'] as bool?,
      canReviewRenter: json['can_review_renter'] as bool?,
    );
  }

  @override
  String toString() {
    return 'CanReviewResponse(canReviewHost: $canReviewHost, canReviewRenter: $canReviewRenter)';
  }
}

class BookingReviewsResponse {
  final String? bookingId;
  final List<BookingReviewResponse> reviews;
  final int? total;
  final double? averageRating;
  final String? bookingStatus;
  final CanReviewResponse? canReview;

  const BookingReviewsResponse({
    this.bookingId,
    required this.reviews,
    this.total,
    this.averageRating,
    this.bookingStatus,
    this.canReview,
  });

  factory BookingReviewsResponse.fromJson(dynamic json) {
    return BookingReviewsResponse(
      bookingId: json['booking_id'] as String?,
      reviews: (json['reviews'] as List<dynamic>?)
              ?.map((review) => BookingReviewResponse.fromJson(review))
              .toList() ??
          [],
      total: json['total'] as int?,
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      bookingStatus: json['booking_status'] as String?,
      canReview: json['can_review'] != null 
          ? CanReviewResponse.fromJson(json['can_review'])
          : null,
    );
  }

  @override
  String toString() {
    return 'BookingReviewsResponse(bookingId: $bookingId, total: $total, averageRating: $averageRating)';
  }
}
