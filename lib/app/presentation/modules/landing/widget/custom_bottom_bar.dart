
import 'package:music_near_me/app/presentation/modules/landing/models/nav_item_data.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnimatedBottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final void Function(int) onItemTapped;
  final List<NavItemData> navItems;

  const AnimatedBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.navItems,
  });

  @override
  State<AnimatedBottomNavBar> createState() => _AnimatedBottomNavBarState();
}


class _AnimatedBottomNavBarState extends State<AnimatedBottomNavBar> {
    Color get activeColor => context.color.primary; // purple
    Color get inactiveColor => darkGrey; // light gray


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric( vertical: dimen_12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(dimen_12.r),
          topRight: Radius.circular(dimen_12.r),
        ),
        boxShadow: [
          BoxShadow(
            color: darkGrey.withValues(alpha: 0.1),
            offset: const Offset(0, 1),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
        border: Border.all(
          color: darkGrey.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(widget.navItems.length, (index) {
          final isSelected = widget.selectedIndex == index;
          final item = widget.navItems[index];

          return InkWell(
            onTap: () => widget.onItemTapped(index),
            borderRadius: BorderRadius.circular(24),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  if (isSelected)
                    Positioned(
                      top: -dimen_12,
                      child: _TopSemicircleIndicator(
                        color: activeColor,
                        width: 18,
                      ),
                    ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        item.iconAsset,
                        width: 28,
                        height: 28,
                        colorFilter: ColorFilter.mode(
                          isSelected ? activeColor : inactiveColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: isSelected ? activeColor : inactiveColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TopSemicircleIndicator extends StatelessWidget {
  final Color color;
  final double width;

  const _TopSemicircleIndicator({
    required this.color,
    this.width = 18,
  });

  @override
  Widget build(BuildContext context) {
    final double height = width / 2; // perfect half-circle (radius)
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _SemicirclePainter(
          color: color,
        ),
      ),
    );
  }
}

class _SemicirclePainter extends CustomPainter {
  final Color color;

  _SemicirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final double diameter = size.width;
    final Rect circleRect = Rect.fromCircle(
      center: Offset(diameter / 2, 0),
      radius: diameter / 2,
    );

    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..arcTo(circleRect, 0, 3.141592653589793, false)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SemicirclePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
