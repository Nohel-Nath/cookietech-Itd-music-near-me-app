import 'package:music_near_me/app/presentation/shared/widget/colorable_car_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VehicleIconSection extends StatelessWidget {
  final Color vehicleColor;

  const VehicleIconSection({super.key, required this.vehicleColor});

  @override
  Widget build(BuildContext context) {
    return ColorableCarIcon(baseColor: vehicleColor, width: 44.w, height: 44.h);
  }
}
