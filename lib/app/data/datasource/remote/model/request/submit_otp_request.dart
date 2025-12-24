class SubmitOtpRequest {
  final String email;
  final String otpCode;
  final String otpType;

  SubmitOtpRequest({
    required this.email,
    required this.otpCode,
    required this.otpType,
  });

  factory SubmitOtpRequest.fromJson(Map<String, dynamic> json) {
    return SubmitOtpRequest(
      email: json['email'] as String,
      otpCode: json['otp_code'] as String,
      otpType: json['otp_type'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'otp_code': otpCode,
      'otp_type': otpType,
    };
  }
}
