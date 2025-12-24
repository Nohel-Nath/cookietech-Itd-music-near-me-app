import 'package:music_near_me/app/domain/model/otp.dart';

import 'package:music_near_me/app/domain/model/otp_sent.dart';
import 'package:music_near_me/app/domain/model/profile.dart';

abstract class AuthRepository {
  /// Logs in a user with username and password
  Future<Profile?> login({required String username, required String password});

  /// Registers a new user with email and password
  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  /// Logs in a user with Google account
  Future<void> loginWithGoogle({
    required String email,
    required String idToken,
  });

  /// Logs in a user with Apple account
  Future<void> loginWithApple({
    required String email,
    required String idToken,
    required String givenName,
    required String familyName,
  });

  /// Checks if user is already logged in
  bool get isLoggedIn;

  /// Logs out the current user
  Future<void> logout();

  /// Sends password reset email
  Future<OtpSent> forgotPassword(String email);

  /// Validates reset password token
  Future<bool> validateResetToken(String token);

  /// Resets password with email, OTP code, and new password
  Future<void> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  });

  /// Validates reset password token
  Future<OtpSent> resendOtp({required String email, required OtpType otpType});

  Future<void> submitOtp(SubmitOtp otp);
}
