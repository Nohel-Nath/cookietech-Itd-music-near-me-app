import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';


class SwitchRoleUseCase {
  final ProfileRepository _profileRepository;

  SwitchRoleUseCase({
    required ProfileRepository profileRepository,
  }) : _profileRepository = profileRepository;

  Future<UserRole> call() async {
    Profile profile = await _profileRepository.getProfile();
    final userRole = profile.role;
    final UserRole toRole = userRole == UserRole.driver ? UserRole.host : UserRole.driver;
    final UserRole currentRole = await _profileRepository.switchRole(toRole);
    if(userRole != currentRole){
      profile = await _profileRepository.getProfile(forceRefresh: true);
    }
    return profile.role;
  }
}
