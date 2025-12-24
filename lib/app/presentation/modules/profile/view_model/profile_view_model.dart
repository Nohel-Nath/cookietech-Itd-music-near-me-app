import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/use_case/logout_use_case.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/domain/use_case/switch_role_use_case.dart';

class ProfileViewModel extends ViewModel {
  late final repository = inject<ProfileRepository>();

  late final logoutUseCase = inject<LogoutUseCase>();

  void logout() {
    logoutUseCase.execute();
  }

  late final _switchRoleUseCase = inject<SwitchRoleUseCase>();

  late final CommandState<UserRole> switchRoleCommand = createCommandState(
    action: _switchRole,
  );

  // Loads the profile from repository
  late final CommandState<Profile> loadProfileCommand = createCommandState(
    action: _loadProfile,
  );

  Future<Profile> _loadProfile() async {
    return repository.getProfile();
  }

  Future<UserRole> _switchRole() {
    return _switchRoleUseCase.call();
  }
}
