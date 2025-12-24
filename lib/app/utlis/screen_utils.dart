
import 'package:flutter/cupertino.dart';

void safe(BuildContext context, Future<void> Function() callback) {
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await callback();
  });
}


String formatSeconds(int totalSeconds) {
  final int hours = totalSeconds ~/ 3600;
  final int minutes = (totalSeconds % 3600) ~/ 60;
  final int seconds = totalSeconds % 60;

  final String mm = minutes.toString().padLeft(2, '0');
  final String ss = seconds.toString().padLeft(2, '0');

  if (hours > 0) {
    final String hh = hours.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  } else {
    return '$mm:$ss';
  }
}