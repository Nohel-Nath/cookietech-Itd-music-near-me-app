import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/widgets/vehicle_icon_section.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/widgets/vehicle_info_section.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/widgets/selection_radio_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VehicleCard extends StatelessWidget {
  final Vehicle vehicle;
  final bool isSelected;
  final VoidCallback onTap;

  const VehicleCard({
    super.key,
    required this.vehicle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: _parseColor(vehicle.color).withValues(alpha: 0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _parseColor(vehicle.color).withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: _parseColor(vehicle.color).withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              padding: EdgeInsets.all(6.w),
              child: VehicleIconSection(
                vehicleColor: _parseColor(vehicle.color),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: VehicleInfoSection(
                vehicleName: vehicle.displayName,
                vehicleType: vehicle.vehicleType.name,
                plateNumber: vehicle.licensePlate,
              ),
            ),
            SelectionRadioButton(isSelected: isSelected),
          ],
        ),
      ),
    );
  }

  Color _parseColor(String colorHex) {
    try {
      if (colorHex.startsWith('#')) {
        return Color(int.parse(colorHex.substring(1), radix: 16) + 0xFF000000);
      }
      return Colors.grey;
    } catch (e) {
      return Colors.grey;
    }
  }
}
