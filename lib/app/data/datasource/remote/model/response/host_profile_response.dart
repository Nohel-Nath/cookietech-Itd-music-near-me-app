class HostProfileResponse {
  final String? id;
  final String? name;
  final String? phone;
  final String? email;
  final String? profileImageUrl;
  final String? joinedDate;
  final bool? isVerified;
  final int? totalListings;
  final int? completedBookings;
  final double? averageRating;
  final int? totalReviews;

  const HostProfileResponse({
    this.id,
    this.name,
    this.phone,
    this.email,
    this.profileImageUrl,
    this.joinedDate,
    this.isVerified,
    this.totalListings,
    this.completedBookings,
    this.averageRating,
    this.totalReviews,
  });

  factory HostProfileResponse.fromJson(dynamic json) {
    return HostProfileResponse(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      joinedDate: json['joined_date'] as String?,
      isVerified: json['is_verified'] as bool?,
      totalListings: json['total_listings'] as int?,
      completedBookings: json['completed_bookings'] as int?,
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      totalReviews: json['total_reviews'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'profile_image_url': profileImageUrl,
      'joined_date': joinedDate,
      'is_verified': isVerified,
      'total_listings': totalListings,
      'completed_bookings': completedBookings,
      'average_rating': averageRating,
      'total_reviews': totalReviews,
    };
  }

  HostProfileResponse copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? profileImageUrl,
    String? joinedDate,
    bool? isVerified,
    int? totalListings,
    int? completedBookings,
    double? averageRating,
    int? totalReviews,
  }) {
    return HostProfileResponse(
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

  @override
  String toString() {
    return 'HostProfileResponse(id: $id, name: $name, phone: $phone, email: $email, profileImageUrl: $profileImageUrl, joinedDate: $joinedDate, isVerified: $isVerified, totalListings: $totalListings, completedBookings: $completedBookings, averageRating: $averageRating, totalReviews: $totalReviews)';
  }
}
