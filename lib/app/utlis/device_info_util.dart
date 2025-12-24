import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

/// Utility class to get device information
class DeviceInfoUtil {
  /// Get device type based on platform
  static String getDeviceType() {
    if (Platform.isAndroid) {
      return 'android';
    } else if (Platform.isIOS) {
      return 'ios';
    } else {
      return 'unknown';
    }
  }

  /// Get detailed device info including version and model
  static Future<String> getDetailedDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        return 'Android ${androidInfo.version.release} - ${androidInfo.model}';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        return 'iOS ${iosInfo.systemVersion} - ${iosInfo.model}';
      } else {
        return 'Unknown Device';
      }
    } catch (e) {
      // Fallback to basic platform info if device_info fails
      if (Platform.isAndroid) {
        return 'Android Device';
      } else if (Platform.isIOS) {
        return 'iOS Device';
      } else {
        return 'Unknown Device';
      }
    }
  }

  /// Get unique device ID based on hardware fingerprint
  /// This creates a consistent device ID based on hardware characteristics
  /// that will be the same for the same physical device
  static Future<String> getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;

        // Create a consistent fingerprint using stable hardware characteristics
        final characteristics = [
          androidInfo.model,
          androidInfo.manufacturer,
          androidInfo.hardware,
          androidInfo.board,
          androidInfo.bootloader,
          androidInfo.fingerprint,
        ].where((s) => s.isNotEmpty).join('_');

        final characteristicsHash = characteristics.hashCode.abs();
        return 'android_$characteristicsHash';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;

        // Create a consistent fingerprint using stable iOS characteristics
        final characteristics = [
          iosInfo.model,
          iosInfo.localizedModel,
          iosInfo.systemName,
          iosInfo.identifierForVendor ?? '',
        ].where((s) => s.isNotEmpty).join('_');

        final characteristicsHash = characteristics.hashCode.abs();
        return 'ios_$characteristicsHash';
      } else {
        return 'unknown_device';
      }
    } catch (e) {
      // Fallback using platform info
      if (Platform.isAndroid) {
        return 'android_fallback';
      } else if (Platform.isIOS) {
        return 'ios_fallback';
      } else {
        return 'unknown_fallback';
      }
    }
  }
}
