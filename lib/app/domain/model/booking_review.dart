import 'package:equatable/equatable.dart';

enum ReviewType {
  renterToHost('renter_to_host'),
  hostToRenter('host_to_renter');

  const ReviewType(this.value);
  final String value;

  static ReviewType fromString(String value) {
    switch (value) {
      case 'renter_to_host':
        return ReviewType.renterToHost;
      case 'host_to_renter':
        return ReviewType.hostToRenter;
      default:
        throw ArgumentError('Unknown ReviewType: $value');
    }
  }
}

class BookingReview extends Equatable {
  final String id;
  final String bookingId;
  final String listingId;
  final String reviewerId;
  final int rating;
  final String reviewText;
  final ReviewType reviewType;
  final DateTime createdAt;
  final String reviewerName;

  const BookingReview({
    required this.id,
    required this.bookingId,
    required this.listingId,
    required this.reviewerId,
    required this.rating,
    required this.reviewText,
    required this.reviewType,
    required this.createdAt,
    required this.reviewerName,
  });

  @override
  List<Object?> get props => [
        id,
        bookingId,
        listingId,
        reviewerId,
        rating,
        reviewText,
        reviewType,
        createdAt,
        reviewerName,
      ];

  @override
  String toString() {
    return 'BookingReview(id: $id, rating: $rating, reviewType: $reviewType, reviewerName: $reviewerName)';
  }
}

class CanReview extends Equatable {
  final bool canReviewHost;
  final bool canReviewRenter;

  const CanReview({
    required this.canReviewHost,
    required this.canReviewRenter,
  });

  @override
  List<Object?> get props => [canReviewHost, canReviewRenter];

  @override
  String toString() {
    return 'CanReview(canReviewHost: $canReviewHost, canReviewRenter: $canReviewRenter)';
  }
}

class BookingReviews extends Equatable {
  final String bookingId;
  final List<BookingReview> reviews;
  final int total;
  final double averageRating;
  final String bookingStatus;
  final CanReview canReview;

  const BookingReviews({
    required this.bookingId,
    required this.reviews,
    required this.total,
    required this.averageRating,
    required this.bookingStatus,
    required this.canReview,
  });

  @override
  List<Object?> get props => [
        bookingId,
        reviews,
        total,
        averageRating,
        bookingStatus,
        canReview,
      ];

  @override
  String toString() {
    return 'BookingReviews(bookingId: $bookingId, total: $total, averageRating: $averageRating)';
  }
}
