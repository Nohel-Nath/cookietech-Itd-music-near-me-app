class UserDetailsApiResponse {
  final String? id;
  final String? email;
  final String? role;
  final bool? isEmailVerified;
  final bool? isPhoneVerified;
  final String? createdAt;
  final String? name;
  final String? profileImageUrl;
  final String? averageDriverRating;
  final String? averageHostRating;
  final int? totalDriverReviews;
  final int? totalHostReviews;

  UserDetailsApiResponse({
    this.id,
    this.email,
    this.role,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.createdAt,
    this.name,
    this.profileImageUrl,
    this.averageDriverRating,
    this.averageHostRating,
    this.totalDriverReviews,
    this.totalHostReviews,
  });

  factory UserDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return UserDetailsApiResponse(
      id: json['id'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      isEmailVerified: json['is_email_verified'] as bool?,
      isPhoneVerified: json['is_phone_verified'] as bool?,
      createdAt: json['created_at'] as String?,
      name: json['name'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      averageDriverRating: json['average_driver_rating'] as String?,
      averageHostRating: json['average_host_rating'] as String?,
      totalDriverReviews: json['total_driver_reviews'] as int?,
      totalHostReviews: json['total_host_reviews'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'role': role,
      'is_email_verified': isEmailVerified,
      'is_phone_verified': isPhoneVerified,
      'created_at': createdAt,
      'name': name,
      'profile_image_url': profileImageUrl,
      'average_driver_rating': averageDriverRating,
      'average_host_rating': averageHostRating,
      'total_driver_reviews': totalDriverReviews,
      'total_host_reviews': totalHostReviews,
    };
  }

  @override
  String toString() {
    return 'UserDetailsApiResponse(id: $id, email: $email, role: $role, isEmailVerified: $isEmailVerified, isPhoneVerified: $isPhoneVerified, createdAt: $createdAt, name: $name, profileImageUrl: $profileImageUrl, averageDriverRating: $averageDriverRating, averageHostRating: $averageHostRating, totalDriverReviews: $totalDriverReviews, totalHostReviews: $totalHostReviews)';
  }
}
