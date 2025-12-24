
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/utlis/utils.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/domain/use_case/send_fcm_token_use_case.dart';
import 'package:music_near_me/app/core/services/push_notification_service.dart';

/// Parameters required to perform a login.
class LoginParams {
  final String username;
  final String password;

  LoginParams({required this.username, required this.password});
}

/// Use case for logging in a user.
class LoginUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final SendFcmTokenUseCase _sendFcmTokenUseCase =
      inject<SendFcmTokenUseCase>();

  LoginUseCase();

  /// Executes the login flow and returns the authenticated [Profile].
  ///
  /// Throws on failure.
  Future<AuthState> execute(LoginParams params) async {
    final profile = await _authRepository.login(
      username: params.username,
      password: params.password,
    );

    // Send FCM token after successful login (asynchronously)
    _sendFcmTokenAsync();

    return profileToAuthState(profile);
  }

  /// Send FCM token asynchronously without blocking
  Future<void> _sendFcmTokenAsync() async {
    try {
      // Get FCM token from push notification service
      final pushNotificationService = PushNotificationService();
      final token = await pushNotificationService.getToken();

      if (token != null) {
        await _sendFcmTokenUseCase.execute(token);
      }
    } catch (e) {
      // Don't fail login if FCM token sending fails
      // Log error but continue with login flow
    }
  }
}
