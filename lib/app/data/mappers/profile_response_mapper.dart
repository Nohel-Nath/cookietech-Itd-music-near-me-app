import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/profile_response.dart';

extension ProfileResponseMapper on ProfileResponse {
  /// Maps a [ProfileResponse] (DTO) to the Domain [Profile] entity.
  Profile toProfile() {
    return Profile(
      id: id ?? '',
      email: email ?? '',
      name: userDetails?.name ?? '',
      phoneNumber: phoneNumber,
      role: _parseRole(role),
      profileImageUrl: profileImageUrl,
      dateOfBirth: dateOfBirth,
      status: _mapStatus(status),
      driverLicenseNumber: null, // Not available in new structure
      driverLicenseVerified: false, // Not available in new structure
      hostVerified: false, // Not available in new structure
      isEmailVerified: isEmailVerified ?? false,
      isPhoneVerified: isPhoneVerified ?? false,
      isOtpVerified: false, // Not available in new structure
      isProfileComplete: isProfileComplete ?? false,
      stripeAccountId: null, // Not available in new structure
      stripeCustomerId: null, // Not available in new structure
      averageDriverRating: averageDriverRating ?? '0.0',
      averageHostRating: averageHostRating ?? '0.0',
      totalDriverReviews: totalDriverReviews ?? 0,
      totalHostReviews: totalHostReviews ?? 0,
      gender: _parseGender(gender),
      bookingCount: bookingCount ?? 0,
    );
  }

  ProfileStatus _mapStatus(String? status) {
    switch (status) {
      case 'active':
        return ProfileStatus.active;
      case 'inactive':
        return ProfileStatus.inactive;
      default:
        return ProfileStatus.notFound;
    }
  }

  Gender _parseGender(String? genderString) {
    if (genderString == null) return Gender.other;
    return Gender.values.firstWhere(
      (g) => g.name == genderString.toLowerCase(),
      orElse: () => Gender.other,
    );
  }

  UserRole _parseRole(String? roleString) {
    if (roleString == null) return UserRole.host; // Default to host if null
    return UserRole.values.firstWhere(
      (r) => r.name == roleString.toLowerCase(),
      orElse: () => UserRole.driver, // Default to host if not found
    );
  }
}
