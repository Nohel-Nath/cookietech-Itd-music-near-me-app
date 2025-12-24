import 'package:music_near_me/app/presentation/styles/assets.dart';
  

enum AccessibilityFeatureIcon {
  wheelChairAccess(icon: 'wheelchair-accessible', path: AppAssets.icWheelChair),
  elevatorAccess(icon: 'elevator-access', path: AppAssets.icElevator),
  wideSpace(icon: 'wide-parking-spaces', path: AppAssets.icWideSpace),
  rampAccess(icon: 'ramp-access', path: AppAssets.icRamp);

  final String icon;
  final String path;

  const AccessibilityFeatureIcon({required this.icon, required this.path});

  @override
  String toString() => icon;
}
