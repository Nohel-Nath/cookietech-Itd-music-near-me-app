class OtpSent {
  final String? message;
  final int? expiresInMinutes;

  OtpSent({this.message, this.expiresInMinutes});

  @override
  String toString() {
    return 'OtpSent(message: $message, expiresInMinutes: $expiresInMinutes)';
  }
}
