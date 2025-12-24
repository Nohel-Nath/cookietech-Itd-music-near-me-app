
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';


class GetUserDetailsUseCase {
  late final ProfileRepository _profileRepository;

  GetUserDetailsUseCase() {
    _profileRepository = inject<ProfileRepository>();
  }

  /// Get user details by user ID
  ///
  /// [userId] The ID of the user to fetch details for
  /// Returns [Profile] containing user details
  /// Throws [NetworkException] if request fails
  Future<Profile> execute(String userId) async {
    return await _profileRepository.getUserDetails(userId);
  }
}
