import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'colorable_car_icon.dart';

/// Example usage of ColorableCarIcon with different colors
class ColorableCarExample extends StatelessWidget {
  const ColorableCarExample({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.amber,
      Colors.pink,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Colorable Car Icons'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: colors.length,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: colors[index].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: colors[index].withOpacity(0.3),
                ),
              ),
              child: ColorableCarIcon(
                baseColor: colors[index],
                width: 60.w,
                height: 60.h,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Static helper methods for generating car colors
class CarColors {
  static const List<Color> vehicleColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.amber,
    Colors.pink,
    Colors.indigo,
    Colors.brown,
    Colors.cyan,
    Colors.lime,
  ];

  /// Get a random car color
  static Color getRandomColor() {
    return vehicleColors[DateTime.now().millisecondsSinceEpoch % vehicleColors.length];
  }

  /// Get a specific color by index
  static Color getColorByIndex(int index) {
    return vehicleColors[index % vehicleColors.length];
  }
}
