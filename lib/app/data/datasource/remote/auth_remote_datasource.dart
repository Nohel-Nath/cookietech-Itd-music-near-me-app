
import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/apple_login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/forgot_password_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/google_login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/login_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/resend_otp_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/reset_password_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/signup_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/submit_otp_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/auth_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/forgot_password_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/resend_otp_response.dart';


abstract class AuthRemoteDatasource {
  /// Login with email and password
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<AuthResponse> callLoginWithEmail(LoginRequest request);

  /// Sign up with email and password
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<AuthResponse> callSignUpWithEmail(SignUpRequest request);

  /// Login with social providers (Google, Apple, etc.)
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<AuthResponse> callGoogleLogin(GoogleLoginRequest request);

  /// Login with Apple
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<AuthResponse> callAppleLogin(AppleLoginRequest request);

  /// Login with social providers (Google, Apple, etc.)
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<AuthResponse> refreshToken();

  /// Login with social providers (Google, Apple, etc.)
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<ResendOtpResponse> resendOtp(ResendOtpRequest request);

  Future<void> submitOtp(SubmitOtpRequest otp);

  /// Request password reset code
  ///
  /// Returns [ForgotPasswordResponse] containing message and expiration time
  /// Throws [NetworkException] if request fails
  Future<ForgotPasswordResponse> forgotPassword(ForgotPasswordRequest request);

  /// Reset password with email, OTP code, and new password
  ///
  /// Returns void on success
  /// Throws [NetworkException] if request fails
  Future<void> resetPassword(ResetPasswordRequest request);
}

class AuthRemoteDatasourceImpl extends BaseDatasourceImpl
    implements AuthRemoteDatasource {
  final AuthApi route = ApiRoutes.auth;

  @override
  Future<AuthResponse> callLoginWithEmail(LoginRequest request) async {
    return await client.post<AuthResponse>(
      route.login,
      data: request.toJson(),
      parser: (data) => AuthResponse.fromJson(data),
    );
  }

  @override
  Future<AuthResponse> callSignUpWithEmail(SignUpRequest request) async {
    return await client.post<AuthResponse>(
      route.register,
      data: request.toJson(),
      parser: (data) => AuthResponse.fromJson(data),
    );
  }

  @override
  Future<AuthResponse> callGoogleLogin(GoogleLoginRequest request) async {
    return await client.post<AuthResponse>(
      route.googleLogin,
      data: request.toJson(),
      parser: (data) => AuthResponse.fromJson(data),
    );
  }

  @override
  Future<AuthResponse> callAppleLogin(AppleLoginRequest request) async {
    return await client.post<AuthResponse>(
      route.appleLogin,
      data: request.toJson(),
      parser: (data) => AuthResponse.fromJson(data),
    );
  }

  @override
  Future<AuthResponse> refreshToken() async {
    return await client.get<AuthResponse>(
      route.refresh,
      parser: (data) => AuthResponse.fromJson(data),
    );
  }

  @override
  Future<ResendOtpResponse> resendOtp(ResendOtpRequest request) async {
    return await client.post<ResendOtpResponse>(
      route.resendOtp,
      data: request.toJson(),
      parser: (data) => ResendOtpResponse.fromJson(data),
    );
  }

  @override
  Future<void> submitOtp(SubmitOtpRequest otp) async {
    return await client.post<void>(
      route.verifyOtp,
      data: otp.toJson(),
      parser: (data) {},
    );
  }

  @override
  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordRequest request,
  ) async {
    return await client.post<ForgotPasswordResponse>(
      route.forgotPassword,
      data: request.toJson(),
      parser: (data) => ForgotPasswordResponse.fromJson(data),
    );
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    return await client.post<void>(
      route.resetPassword,
      data: request.toJson(),
      parser: (data) {},
    );
  }
}
