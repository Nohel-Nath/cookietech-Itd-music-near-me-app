
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';


class GetProfileUseCase {
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();

  /// Executes the forgot password flow and returns the [ForgotPassword] response.
  ///
  /// Throws on failure.
  Future<Profile> execute({bool foreRefresh = false}) async {
    return _profileRepository.getProfile(forceRefresh: foreRefresh);
  }
}