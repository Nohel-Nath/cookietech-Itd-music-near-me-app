
import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/utlis/utils.dart';


class CheckAuthStatusUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();

  CheckAuthStatusUseCase();

  /// Checks the user's authentication state and returns the appropriate [AuthState].
  Future<AuthState> execute({bool forceRefresh = true} ) async {
    final userConfig = await _profileRepository.getUserConfig();
    final onboardingCompleted = userConfig?.onboardingCompleted ?? false;
    if (!onboardingCompleted) {
      return const OnboardingRequired();
    }
    if (!_authRepository.isLoggedIn) {
      return const Unauthenticated();
    }

    final isAllPermissionsGranted =
        await PermissionManager.instance.isAllPermissionsGranted();

    if (!isAllPermissionsGranted) {
      return const NotAllPermissionGranted();
    }

    try {
      final profile = await _profileRepository.getProfile(forceRefresh: forceRefresh);
      return profileToAuthState(profile);
    } catch (e) {
      return const Unauthenticated();
    }
  }
}
