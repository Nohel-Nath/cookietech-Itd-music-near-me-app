import 'package:music_near_me/app/data/datasource/local/profile_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/google_login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/apple_login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/resend_otp_request.dart';
import 'package:music_near_me/app/data/mappers/auth_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/profile_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/resend_otp_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/forgot_password_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/submit_otp_request_mapper.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/data/datasource/remote/auth_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/forgot_password_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/reset_password_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/signup_request.dart';
import 'package:music_near_me/app/data/session_service/session_service.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';

class AuthRepositoryImpl implements AuthRepository {
  late final AuthRemoteDatasource _remoteDataSource =
      inject<AuthRemoteDatasource>();
  late final SessionService _sessionService = inject<SessionService>();
  late final profileLocalDataSource = inject<ProfileLocalDataSource>();

  @override
  bool get isLoggedIn => _sessionService.isLoggedIn;

  @override
  Future<Profile?> login({
    required String username,
    required String password,
  }) async {
    final response = await _remoteDataSource.callLoginWithEmail(
      LoginRequest(username: username, password: password),
    );
    await _sessionService.saveAuthCredentials(
      response.toCredentials(email: username, provider: 'email_password'),
    );

    if (response.user != null) {
      await profileLocalDataSource.updateAndSave(response.user!);
    }

    return response.user?.toProfile();
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.callSignUpWithEmail(
      SignUpRequest(email: email, password: password, name: name),
    );
    await _sessionService.saveAuthCredentials(
      response.toCredentials(email: email, provider: 'email_password'),
    );
    if (response.user != null) {
      await profileLocalDataSource.updateAndSave(response.user!);
    }
  }

  @override
  Future<void> loginWithGoogle({
    required String email,
    required String idToken,
  }) async {
    final response = await _remoteDataSource.callGoogleLogin(
      GoogleLoginRequest(idToken: idToken),
    );
    await _sessionService.saveAuthCredentials(
      response.toCredentials(email: email, provider: 'google'),
    );
  }

  @override
  Future<void> loginWithApple({
    required String email,
    required String idToken,
    required String givenName,
    required String familyName,
  }) async {
    final response = await _remoteDataSource.callAppleLogin(
      AppleLoginRequest(
        idToken: idToken,
        firstName: givenName,
        lastName: familyName,
      ),
    );
    await _sessionService.saveAuthCredentials(
      response.toCredentials(email: email, provider: 'apple'),
    );
  }

  @override
  Future<void> logout() async {
    if (!isLoggedIn) {
      throw Exception('Not logged in yet bro');
    }
    await _sessionService.clear();
  }

  @override
  Future<OtpSent> forgotPassword(String email) async {
    final response = await _remoteDataSource.forgotPassword(
      ForgotPasswordRequest(email: email),
    );
    return response.toForgotPassword();
  }

  @override
  Future<bool> validateResetToken(String token) {
    // TODO: implement validateResetToken
    throw UnimplementedError();
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  }) async {
    await _remoteDataSource.resetPassword(
      ResetPasswordRequest(email: email, newPassword: newPassword),
    );
  }

  @override
  Future<OtpSent> resendOtp({
    required String email,
    required OtpType otpType,
  }) async {
    return (await _remoteDataSource.resendOtp(
      ResendOtpRequest(email: email, otpType: otpType.value),
    )).toEmailVerification();
  }

  @override
  Future<void> submitOtp(SubmitOtp otp) async {
    await _remoteDataSource.submitOtp(otp.toSubmitOtpRequest());
  }
}
