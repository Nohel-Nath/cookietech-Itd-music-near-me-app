/// Repository interface for FCM token operations
abstract class FcmTokenRepository {
  /// Send FCM token to server
  Future<void> sendFcmToken({
    required String token,
    required String deviceId,
    required String deviceType,
    required String deviceInfo,
  });
}
