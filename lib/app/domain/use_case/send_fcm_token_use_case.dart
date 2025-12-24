import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/fcm_token_repository.dart';
import 'package:music_near_me/app/utlis/device_info_util.dart';


/// Use case for sending FCM token to server
class SendFcmTokenUseCase {
  late final FcmTokenRepository _fcmTokenRepository =
      inject<FcmTokenRepository>();

  SendFcmTokenUseCase();

  /// Executes the send FCM token flow with just a token
  /// Device information is handled internally
  ///
  /// Throws on failure
  Future<void> execute(String token) async {
    final deviceId = await DeviceInfoUtil.getDeviceId();
    final deviceInfo = await DeviceInfoUtil.getDetailedDeviceInfo();

    await _fcmTokenRepository.sendFcmToken(
      token: token,
      deviceId: deviceId,
      deviceType: DeviceInfoUtil.getDeviceType(),
      deviceInfo: deviceInfo,
    );
  }
}
