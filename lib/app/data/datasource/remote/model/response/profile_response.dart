import 'package:music_near_me/app/data/datasource/local/storage/storable.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/user_details_response.dart';

class ProfileResponse extends Storable {
  final String? id;
  final String? email;
  final String? role;
  final String? phoneNumber;
  final bool? isProfileComplete;
  final String? status;
  final bool? isEmailVerified;
  final bool? isPhoneVerified;
  final String? googleId;
  final double? lastKnownLatitude;
  final double? lastKnownLongitude;
  final String? createdAt;
  final String? updatedAt;
  final String? lastLoginAt;
  final UserDetailsResponse? userDetails;
  final int? bookingCount;

  ProfileResponse({
    this.id,
    this.email,
    this.role,
    this.phoneNumber,
    this.isProfileComplete,
    this.status,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.googleId,
    this.lastKnownLatitude,
    this.lastKnownLongitude,
    this.createdAt,
    this.updatedAt,
    this.lastLoginAt,
    this.userDetails,
    this.bookingCount,
  });

  ProfileResponse copyWith({
    String? id,
    String? email,
    String? role,
    String? phoneNumber,
    bool? isProfileComplete,
    String? status,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    String? googleId,
    double? lastKnownLatitude,
    double? lastKnownLongitude,
    String? createdAt,
    String? updatedAt,
    String? lastLoginAt,
    UserDetailsResponse? userDetails,
    int? bookingCount,
  }) {
    return ProfileResponse(
      id: id ?? this.id,
      email: email ?? this.email,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      status: status ?? this.status,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      googleId: googleId ?? this.googleId,
      lastKnownLatitude: lastKnownLatitude ?? this.lastKnownLatitude,
      lastKnownLongitude: lastKnownLongitude ?? this.lastKnownLongitude,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      userDetails: userDetails ?? this.userDetails,
      bookingCount: bookingCount ?? this.bookingCount,
    );
  }

  factory ProfileResponse.fromJson(dynamic json) {
    return ProfileResponse(
      id: json['id'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      phoneNumber: json['phone_number'] as String?,
      isProfileComplete: json['is_profile_complete'] as bool?,
      status: json['status'] as String?,
      isEmailVerified: json['is_email_verified'] as bool?,
      isPhoneVerified: json['is_phone_verified'] as bool?,
      googleId: json['google_id'] as String?,
      lastKnownLatitude: (json['last_known_latitude'] as num?)?.toDouble(),
      lastKnownLongitude: (json['last_known_longitude'] as num?)?.toDouble(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      lastLoginAt: json['last_login_at'] as String?,
      userDetails: json['user_details'] != null
          ? UserDetailsResponse.fromJson(json['user_details'] as Map<String, dynamic>)
          : null,
      bookingCount: json['booking_count'] as int?,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'role': role,
      'phone_number': phoneNumber,
      'is_profile_complete': isProfileComplete,
      'status': status,
      'is_email_verified': isEmailVerified,
      'is_phone_verified': isPhoneVerified,
      'google_id': googleId,
      'last_known_latitude': lastKnownLatitude,
      'last_known_longitude': lastKnownLongitude,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'last_login_at': lastLoginAt,
      'user_details': userDetails?.toJson(),
      'booking_count': bookingCount,
    };
  }



  String? get profileImageUrl => userDetails?.profileImageUrl;
  String? get dateOfBirth => userDetails?.dateOfBirth;
  String? get gender => userDetails?.gender;
  String? get averageDriverRating => userDetails?.averageDriverRating;
  String? get averageHostRating => userDetails?.averageHostRating;
  int? get totalDriverReviews => userDetails?.totalDriverReviews;
  int? get totalHostReviews => userDetails?.totalHostReviews;
  String? get fullName => userDetails?.name;

  @override
  String toString() {
    return 'ProfileResponse(id: $id, email: $email, role: $role, phoneNumber: $phoneNumber, isProfileComplete: $isProfileComplete, status: $status, isEmailVerified: $isEmailVerified, isPhoneVerified: $isPhoneVerified, googleId: $googleId, lastKnownLatitude: $lastKnownLatitude, lastKnownLongitude: $lastKnownLongitude, createdAt: $createdAt, updatedAt: $updatedAt, lastLoginAt: $lastLoginAt, userDetails: $userDetails, bookingCount: $bookingCount)';
  }
}
