class ForgotPasswordResponse {
  final String? message;
  final String? email;
  final int? expiresInMinutes;

  ForgotPasswordResponse({this.message, this.email, this.expiresInMinutes});

  factory ForgotPasswordResponse.fromJson(dynamic json) {
    return ForgotPasswordResponse(
      message: json['message'] as String?,
      email: json['email'] as String?,
      expiresInMinutes: json['expires_in_minutes'] as int?,
    );
  }
}
