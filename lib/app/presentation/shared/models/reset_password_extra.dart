/// Data model for passing reset password information between screens
class ResetPasswordExtra {
  final String email;
  final String otpCode;

  const ResetPasswordExtra({
    required this.email,
    required this.otpCode,
  });

  @override
  String toString() {
    return 'ResetPasswordExtra(email: $email, otpCode: $otpCode)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResetPasswordExtra &&
        other.email == email &&
        other.otpCode == otpCode;
  }

  @override
  int get hashCode {
    return email.hashCode ^ otpCode.hashCode;
  }
} 