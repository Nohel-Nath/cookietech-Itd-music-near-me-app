class FcmTokenRequest {
  final String token;
  final String deviceId;
  final String deviceType;
  final String deviceInfo;

  const FcmTokenRequest({
    required this.token,
    required this.deviceId,
    required this.deviceType,
    required this.deviceInfo,
  });

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'device_id': deviceId,
      'device_type': deviceType,
      'device_info': deviceInfo,
    };
  }
}
