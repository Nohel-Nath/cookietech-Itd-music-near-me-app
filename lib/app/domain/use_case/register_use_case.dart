
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

import '../model/profile.dart';
import '../repository/auth_repository.dart';
import 'send_fcm_token_use_case.dart';

import 'package:music_near_me/app/core/services/push_notification_service.dart';



/// Parameters required to perform registration.
class RegisterParams {
  final String name;
  final String email;
  final String password;

  RegisterParams({
    required this.email,
    required this.password,
    required this.name,
  });
}

/// Use case for registering a new user.
class RegisterUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();
  late final SendFcmTokenUseCase _sendFcmTokenUseCase = inject<SendFcmTokenUseCase>();

  RegisterUseCase();

  /// Executes the registration flow and returns the authenticated [Profile].
  ///
  /// Throws on failure.
  Future<Profile> execute(RegisterParams params) async {
    await _authRepository.register(email: params.email, password: params.password,name: params.name);
    final profile = await _profileRepository.getProfile();
    
    // Send FCM token after successful registration (asynchronously)
    _sendFcmTokenIfAvailable();
    
    return profile;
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
      // Don't fail registration if FCM token sending fails
      // Log error but continue with registration flow
    }
  }
} 