import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  PermissionManager._();

  static final PermissionManager _instance = PermissionManager._();

  static PermissionManager get instance => _instance;

  Future<bool> requestLocationPermission({BuildContext? context}) async {
    var status = await Permission.location.status;
    if (status.isDenied) {
      status = await Permission.location.request();
    }

    if (status.isPermanentlyDenied && context != null) {
      if (context.mounted) {
        await _showSettingsDialog(
          context,
          'Location permission is permanently denied. Please enable it from app settings to use this feature.',
        );
      }
    }
    return status.isGranted;
  }

  Future<bool> requestNotificationPermission({BuildContext? context}) async {
    var status = await Permission.notification.status;
    if (status.isDenied) {
      status = await Permission.notification.request();
    }
    if (status.isPermanentlyDenied && context != null) {
      if (context.mounted) {
        await _showSettingsDialog(
          context,
          'Notification permission is permanently denied. Please enable it from app settings to receive notifications.',
        );
      }
    }
    return status.isGranted;
  }

  Future<bool> isLocationPermissionGranted() async {
    final status = await Permission.location.status;
    return status.isGranted;
  }

  Future<bool> isNotificationPermissionGranted() async {
    final status = await Permission.notification.status;
    return status.isGranted;
  }

  Future<void> _showSettingsDialog(BuildContext context, String message) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Permission Required'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Settings'),
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
            ),
          ],
        );
      },
    );
  }

  Future<bool> isAllPermissionsGranted() async {
    return await isLocationPermissionGranted() &&
        await isNotificationPermissionGranted();
  }
}
