


import 'package:music_near_me/app/data/datasource/remote/model/response/review_response.dart';

class ListingsReviewsResponse {
  final int totalReviews;
  final double averageRating;
  final int minRating;
  final int maxRating;
  final Map<String, int> ratingDistribution;
  final List<ReviewResponse> recentReviews;

  const ListingsReviewsResponse({
    required this.totalReviews,
    required this.averageRating,
    required this.minRating,
    required this.maxRating,
    required this.ratingDistribution,
    required this.recentReviews,
  });

  factory ListingsReviewsResponse.fromJson(dynamic json) {
    return ListingsReviewsResponse(
      totalReviews: json['total_reviews'] as int? ?? 0,
      averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
      minRating: json['min_rating'] as int? ?? 0,
      maxRating: json['max_rating'] as int? ?? 0,
      ratingDistribution: (json['rating_distribution'] as Map<String, dynamic>?)
          ?.map((key, value) => MapEntry(key, value as int? ?? 0)) ?? {},
      recentReviews: (json['recent_reviews'] as List<dynamic>?)
              ?.map((review) => ReviewResponse.fromJson(review))
              .toList() ??
          [],
    );
  }
}
