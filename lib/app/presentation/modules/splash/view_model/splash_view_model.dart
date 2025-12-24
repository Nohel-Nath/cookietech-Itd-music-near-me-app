import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/use_case/check_auth_status_use_case.dart';
import 'package:music_near_me/app/domain/use_case/push_notification_use_case.dart';

class SplashViewModel extends ViewModel {
  late final CheckAuthStatusUseCase _checkAuthStatusUseCase =
      inject<CheckAuthStatusUseCase>();
  late final PushNotificationUseCase _pushNotificationUseCase =
      inject<PushNotificationUseCase>();

  late final CommandState<AuthState> authState = createCommandState(
    action: _checkAuthStatus,
  );

  Future<AuthState> _checkAuthStatus() async {
    return await _checkAuthStatusUseCase.execute().then((AuthState value) {
      return value;
    });
  }
}
