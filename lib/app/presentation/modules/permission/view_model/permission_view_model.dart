import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';
import 'package:music_near_me/app/presentation/modules/permission/model/permission_step.dart';

class PermissionViewModel extends ViewModel {
  late final _permissionManager = PermissionManager.instance;
  late final MutableState<PermissionStep?> currentStep = createMutableState(
    initialValue: null,
  );

  late final _getProfileUseCase = inject<GetProfileUseCase>();

  PermissionViewModel() {
    _checkPermissions();
  }

  Future<Profile> getProfile() async {
    final profile = await _getProfileUseCase.execute();
    return profile;
  }

  Future<void> _checkPermissions() async {
    final isLocationGranted = await _permissionManager
        .isLocationPermissionGranted();
    if (!isLocationGranted) {
      currentStep.value = PermissionStep.location;
      return;
    }
    final isNotificationGranted = await _permissionManager
        .isNotificationPermissionGranted();
    if (!isNotificationGranted) {
      currentStep.value = PermissionStep.notification;
      return;
    }
    // TODO: Both permissions are granted, navigate to the next screen
  }

  void onLocationPermissionGranted() async {
    if (!(await _permissionManager.isNotificationPermissionGranted())) {
      currentStep.value = PermissionStep.notification;
    }
  }

  void onNotificationPermissionGranted() {
    // TODO: Navigate to the next screen after permissions are handled
  }
}
