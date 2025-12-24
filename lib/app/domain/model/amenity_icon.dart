
import 'package:music_near_me/app/presentation/styles/assets.dart';

enum AmenityIcon {
  securityCamera(icon: 'security_camera', path: AppAssets.icSecurityCamera),
  evCharging(icon: 'ev_station', path: AppAssets.icEvStation),
  accessible(icon: 'access_time', path: AppAssets.icAccessTime),
  valetService(icon: 'person', path: AppAssets.icPerson),
  wifi(icon: 'wifi', path: AppAssets.icWifi),
  acUnit(icon: 'ac_unit', path: AppAssets.icTempControl),
  securityGuard(icon: 'security', path: AppAssets.icSecurity),
  lightBulb(icon: 'lightbulb', path: AppAssets.icLightBulb),
  icShuttle(icon: 'airport_shuttle', path: AppAssets.icShuttle),
  restRoom(icon: 'wc', path: AppAssets.icRestRoom),
  coveredParking(icon: 'covered_parking', path: AppAssets.icCoveredParking),
  carWash(icon: 'local_car_wash', path: AppAssets.icCarWash);

  final String icon;
  final String path;

  const AmenityIcon({required this.icon, required this.path});

  @override
  String toString() => icon;
}
