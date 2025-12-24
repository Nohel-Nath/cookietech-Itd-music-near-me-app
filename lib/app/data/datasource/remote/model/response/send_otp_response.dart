class SendOtpResponse {
  final int? expireTime;
  final int? resendAfter;
  final int? otpLength;
  final String? referenceId;

  SendOtpResponse({
    this.expireTime,
    this.resendAfter,
    this.otpLength,
    this.referenceId,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      expireTime: int.tryParse(json['expireTime']?.toString() ?? ''),
      resendAfter: int.tryParse(json['resendAfter']?.toString() ?? ''),
      otpLength: int.tryParse(json['otpLength']?.toString() ?? ''),
      referenceId: json['referenceId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expireTime': expireTime,
      'resendAfter': resendAfter,
      'otpLength': otpLength,
      'referenceId': referenceId,
    };
  }
}
