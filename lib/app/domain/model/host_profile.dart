import 'package:equatable/equatable.dart';

class HostProfile extends Equatable {
  final String id;
  final String name;
  final String? phone;
  final String email;
  final String? profileImageUrl;
  final DateTime joinedDate;
  final bool isVerified;
  final int totalListings;
  final int completedBookings;
  final double averageRating;
  final int totalReviews;

  const HostProfile({
    required this.id,
    required this.name,
    this.phone,
    required this.email,
    this.profileImageUrl,
    required this.joinedDate,
    required this.isVerified,
    required this.totalListings,
    required this.completedBookings,
    this.averageRating = 0.0,
    required this.totalReviews,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        phone,
        email,
        profileImageUrl,
        joinedDate,
        isVerified,
        totalListings,
        completedBookings,
        averageRating,
        totalReviews,
      ];

  @override
  String toString() {
    return 'HostProfile(id: $id, name: $name, phone: $phone, email: $email, profileImageUrl: $profileImageUrl, joinedDate: $joinedDate, isVerified: $isVerified, totalListings: $totalListings, completedBookings: $completedBookings, averageRating: $averageRating, totalReviews: $totalReviews)';
  }

  /// Creates a copy of this host profile with the given fields replaced with new values
  HostProfile copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? profileImageUrl,
    DateTime? joinedDate,
    bool? isVerified,
    int? totalListings,
    int? completedBookings,
    double? averageRating,
    int? totalReviews,
  }) {
    return HostProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      joinedDate: joinedDate ?? this.joinedDate,
      isVerified: isVerified ?? this.isVerified,
      totalListings: totalListings ?? this.totalListings,
      completedBookings: completedBookings ?? this.completedBookings,
      averageRating: averageRating ?? this.averageRating,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }

  /// Gets the display name for the host
  String get displayName => name;

  /// Checks if the host has any reviews
  bool get hasReviews => totalReviews > 0;

  /// Gets a formatted rating string (e.g., "4.5" or "No rating")
  String get formattedRating {
    if (averageRating > 0) {
      return averageRating.toStringAsFixed(1);
    }
    return 'No rating';
  }

  /// Gets a formatted review count string (e.g., "5 reviews" or "No reviews")
  String get formattedReviewCount {
    if (totalReviews == 0) {
      return 'No reviews';
    } else if (totalReviews == 1) {
      return '1 review';
    } else {
      return '$totalReviews reviews';
    }
  }

  /// Gets a formatted joined date string (e.g., "Joined Sep 2025")
  String get formattedJoinedDate {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return 'Joined ${months[joinedDate.month - 1]} ${joinedDate.year}';
  }

  /// Gets verification status text
  String get verificationStatus => isVerified ? 'Verified' : 'Not verified';

  /// Checks if host has contact information available
  bool get hasContactInfo => phone != null || email.isNotEmpty;
}
