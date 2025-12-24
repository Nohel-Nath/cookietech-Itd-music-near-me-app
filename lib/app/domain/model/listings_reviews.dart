import 'package:equatable/equatable.dart';

class ListingsReviews extends Equatable {
  final int totalReviews;
  final double averageRating;
  final int minRating;
  final int maxRating;
  final Map<String, int> ratingDistribution;
  final List<ReviewSummary> recentReviews;

  const ListingsReviews({
    required this.totalReviews,
    required this.averageRating,
    required this.minRating,
    required this.maxRating,
    required this.ratingDistribution,
    required this.recentReviews,
  });

  @override
  List<Object?> get props => [
        totalReviews,
        averageRating,
        minRating,
        maxRating,
        ratingDistribution,
        recentReviews,
      ];

  @override
  String toString() {
    return 'ListingsReviews(totalReviews: $totalReviews, averageRating: $averageRating)';
  }
}

class ReviewSummary extends Equatable {
  final String id;
  final int rating;
  final String reviewText;
  final String reviewerName;
  final String createdAt;
  final String listingTitle;

  const ReviewSummary({
    required this.id,
    required this.rating,
    required this.reviewText,
    required this.reviewerName,
    required this.createdAt,
    required this.listingTitle,
  });

  @override
  List<Object?> get props => [
        id,
        rating,
        reviewText,
        reviewerName,
        createdAt,
        listingTitle,
      ];

  @override
  String toString() {
    return 'ReviewSummary(id: $id, reviewerName: $reviewerName, rating: $rating)';
  }
}
