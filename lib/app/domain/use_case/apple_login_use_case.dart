
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/utlis/utils.dart';



import '../model/profile.dart';
import '../repository/auth_repository.dart';
import 'send_fcm_token_use_case.dart';

import 'package:music_near_me/app/core/services/push_notification_service.dart';



/// Parameters required to perform Apple login.
class AppleLoginParams {
  final String email;
  final String idToken;
  final String givenName;
  final String familyName;

  AppleLoginParams({
    required this.email,
    required this.idToken,
    required this.givenName,
    required this.familyName,
  });
}

/// Use case for logging in a user with Apple.
class AppleLoginUseCase {

  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();
  late final SendFcmTokenUseCase _sendFcmTokenUseCase = inject<SendFcmTokenUseCase>();
  
  /// Executes the Apple login flow and returns the authenticated [Profile].
  ///
  /// Throws on failure.
  ///
  Future<AuthState> execute(AppleLoginParams params) async {
    await _authRepository.loginWithApple(
      email: params.email,
      idToken: params.idToken,
      givenName: params.givenName,
      familyName: params.familyName,
    );
    final profile = await _profileRepository.getProfile(forceRefresh: true);
    
    // Send FCM token after successful login (asynchronously)
    _sendFcmTokenIfAvailable();
    
    return profileToAuthState(profile);
  }

  /// Send FCM token to server if available (fire-and-forget)
  void _sendFcmTokenIfAvailable() {
    // Fire and forget - don't await or handle errors
    _sendFcmTokenAsync();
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
