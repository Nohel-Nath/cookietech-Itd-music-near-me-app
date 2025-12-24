
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/user_config.dart';

abstract class ProfileRepository {

  Profile? get profile;

  /// fetching profile data
  Future<Profile> getProfile({bool forceRefresh = false});
  Future<UserConfig?> getUserConfig();
  Future<void> updateOnboardingStatus({required bool isOnboarded});

  Future<UserRole> switchRole(UserRole toRole);

  Future<Profile> completeProfile({
    required String name,
    required String phone,
    required String gender,
    required String? profileImagePath,
  });

  Future<Profile> updateProfile({
    String? name,
    String? phoneNumber,
    String? gender,
    String? profileImageUrl,
  });

  /// Get user details by user ID
  Future<Profile> getUserDetails(String userId);

  /// Delete user account
  Future<void> deleteAccount();

  /// Clear cached profile data
  Future<void> clearCache();
}
