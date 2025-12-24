class ResendOtpRequest {
  final String email;
  final String otpType;

  ResendOtpRequest({required this.email, required this.otpType});

  Map<String, dynamic> toJson() {
    return {'email': email, 'otp_type': otpType};
  }
}
