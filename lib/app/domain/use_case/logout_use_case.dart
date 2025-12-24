
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

import '../repository/auth_repository.dart';

/// Use case for logging in a user.
class LogoutUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();

  LogoutUseCase();

  /// Executes the logout flow.
  ///
  /// Throws on failure.
  Future<void> execute() async {
    await _profileRepository.clearCache();
    await _authRepository.logout();
  }
}
