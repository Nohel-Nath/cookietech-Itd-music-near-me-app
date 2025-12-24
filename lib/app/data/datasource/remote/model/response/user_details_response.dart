class UserDetailsResponse {
  final String? id;
  final String? userId;
  final String? name;
  final String? profileImageUrl;
  final String? dateOfBirth;
  final String? gender;
  final String? notificationPreferences;
  final String? averageDriverRating;
  final String? averageHostRating;
  final int? totalDriverReviews;
  final int? totalHostReviews;

  UserDetailsResponse({
    this.id,
    this.userId,
    this.name,
    this.profileImageUrl,
    this.dateOfBirth,
    this.gender,
    this.notificationPreferences,
    this.averageDriverRating,
    this.averageHostRating,
    this.totalDriverReviews,
    this.totalHostReviews,
  });

  factory UserDetailsResponse.fromJson(Map<String, dynamic> json) {
    return UserDetailsResponse(
      id: json['id'] as String?,
      userId: json['user_id'] as String?,
      name: json['name'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      gender: json['gender'] as String?,
      notificationPreferences: json['notification_preferences'] as String?,
      averageDriverRating: json['average_driver_rating'] as String?,
      averageHostRating: json['average_host_rating'] as String?,
      totalDriverReviews: json['total_driver_reviews'] as int?,
      totalHostReviews: json['total_host_reviews'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'profile_image_url': profileImageUrl,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'notification_preferences': notificationPreferences,
      'average_driver_rating': averageDriverRating,
      'average_host_rating': averageHostRating,
      'total_driver_reviews': totalDriverReviews,
      'total_host_reviews': totalHostReviews,
    };
  }

  UserDetailsResponse copyWith({
    String? id,
    String? userId,
    String? name,
    String? profileImageUrl,
    String? dateOfBirth,
    String? gender,
    String? notificationPreferences,
    String? averageDriverRating,
    String? averageHostRating,
    int? totalDriverReviews,
    int? totalHostReviews,
  }) {
    return UserDetailsResponse(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      notificationPreferences: notificationPreferences ?? this.notificationPreferences,
      averageDriverRating: averageDriverRating ?? this.averageDriverRating,
      averageHostRating: averageHostRating ?? this.averageHostRating,
      totalDriverReviews: totalDriverReviews ?? this.totalDriverReviews,
      totalHostReviews: totalHostReviews ?? this.totalHostReviews,
    );
  }

  @override
  String toString() {
    return 'UserDetailsResponse(id: $id, userId: $userId, name: $name, profileImageUrl: $profileImageUrl, dateOfBirth: $dateOfBirth, gender: $gender, notificationPreferences: $notificationPreferences, averageDriverRating: $averageDriverRating, averageHostRating: $averageHostRating, totalDriverReviews: $totalDriverReviews, totalHostReviews: $totalHostReviews)';
  }
}
