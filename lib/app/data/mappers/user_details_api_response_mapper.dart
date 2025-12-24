import 'package:music_near_me/app/data/datasource/remote/model/response/user_details_api_response.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/gender.dart';

extension UserDetailsApiResponseMapper on UserDetailsApiResponse {
  Profile toProfile() {
    return Profile(
      id: id ?? '',
      email: email ?? '',
      name: name ?? '',
      phoneNumber: null, // Not provided in the API response
      role: _mapRole(role),
      profileImageUrl: profileImageUrl,
      dateOfBirth: null, // Not provided in the API response
      status: ProfileStatus.active, // Default to active
      driverLicenseNumber: null, // Not provided in the API response
      driverLicenseVerified: false, // Default to false
      hostVerified: false, // Default to false
      isEmailVerified: isEmailVerified ?? false,
      isPhoneVerified: isPhoneVerified ?? false,
      isProfileComplete: true, // Assume complete if we have basic info
      isOtpVerified: false, // Default to false
      stripeAccountId: null, // Not provided in the API response
      stripeCustomerId: null, // Not provided in the API response
      averageDriverRating: averageDriverRating ?? '0.0',
      averageHostRating: averageHostRating ?? '0.0',
      totalDriverReviews: totalDriverReviews ?? 0,
      totalHostReviews: totalHostReviews ?? 0,
      gender: Gender.other, // Default to other since not provided
      bookingCount: 0, // Default to 0 since not provided
    );
  }

  UserRole _mapRole(String? role) {
    switch (role?.toLowerCase()) {
      case 'driver':
        return UserRole.driver;
      case 'host':
        return UserRole.host;
      default:
        return UserRole.driver; // Default to driver
    }
  }
}
