class ResendOtpResponse {
  final String? message;
  final String? email;
  final int? expiresInMinutes;

  ResendOtpResponse({
    required this.message,
    required this.email,
    required this.expiresInMinutes,
  });

  factory ResendOtpResponse.fromJson(dynamic json) {
    return ResendOtpResponse(
      message: json['message'] as String?,
      email: json['email'] as String?,
      expiresInMinutes: json['expires_in_minutes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'email': email,
      'expires_in_minutes': expiresInMinutes,
    };
  }
}
