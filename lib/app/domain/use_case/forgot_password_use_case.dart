
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';


/// Parameters required to perform forgot password.
class ForgotPasswordParams {
  final String email;

  ForgotPasswordParams({required this.email});
}

/// Use case for handling forgot password flow.
class ForgotPasswordUseCase {
  late final AuthRepository _authRepository = inject<AuthRepository>();

  ForgotPasswordUseCase();

  /// Executes the forgot password flow and returns the [ForgotPassword] response.
  ///
  /// Throws on failure.
  Future<OtpSent> execute(ForgotPasswordParams params) async {
    return _authRepository.forgotPassword(params.email);
  }
}
