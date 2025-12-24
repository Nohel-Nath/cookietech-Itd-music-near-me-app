
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

class UpdateOnboardingStatusUseCase {
  final ProfileRepository _profileRepository;

  UpdateOnboardingStatusUseCase({
    required ProfileRepository profileRepository,
  }) : _profileRepository = profileRepository;

  Future<void> call({required bool isOnboarded}) async {
    await _profileRepository.updateOnboardingStatus(isOnboarded: isOnboarded);
  }
} 