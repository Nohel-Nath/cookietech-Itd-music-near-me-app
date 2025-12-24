import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

/// Use case for deleting user account
class DeleteAccountUseCase {
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();

  DeleteAccountUseCase();

  /// Executes the delete account flow.
  ///
  /// Throws on failure.
  Future<void> execute() async {
    return await _profileRepository.deleteAccount();
  }
}
