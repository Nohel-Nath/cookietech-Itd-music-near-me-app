// domain/model/otp.dart

/// Represents the type of OTP being used.
enum OtpType {
  emailVerification._('EMAIL_VERIFICATION'),
  passwordReset._('RESET_PASSWORD'),
  phoneVerification._('MOBILE_VERIFICATION');

  final String value;

  const OtpType._(this.value);
}

/// Domain entity representing an OTP payload.
class SubmitOtp {
  final String email;
  final String otpCode;
  final OtpType otpType;

  SubmitOtp({
    required this.email,
    required this.otpCode,
    required this.otpType,
  });

  @override
  String toString() {
    return 'SubmitOtp(email: $email, otpCode: $otpCode, otpType: $otpType)';
  }
}
