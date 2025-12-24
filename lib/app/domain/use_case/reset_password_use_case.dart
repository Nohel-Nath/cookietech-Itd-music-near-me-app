  
import 'package:music_near_me/app/di/service_locator.dart';



import '../repository/auth_repository.dart';

/// Parameters required to perform password reset.
class ResetPasswordParams {
  final String email;
  final String otpCode;
  final String newPassword;

  ResetPasswordParams({
    required this.email,
    required this.otpCode,
    required this.newPassword,
  });
}

/// Use case for resetting user password.
class ResetPasswordUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();

  ResetPasswordUseCase();

  /// Executes the password reset flow.
  ///
  /// Throws on failure.
  Future<void> execute(ResetPasswordParams params) async {
    await _authRepository.resetPassword(
      email: params.email,
      otpCode: params.otpCode,
      newPassword: params.newPassword,
    );
  }
} 