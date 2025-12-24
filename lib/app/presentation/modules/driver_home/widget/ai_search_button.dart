import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';

class AISearchButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Duration animationDuration;

  const AISearchButton({
    super.key,
    this.onPressed,
    this.animationDuration = const Duration(seconds: 3),
  });

  @override
  State<AISearchButton> createState() => _AISearchButtonState();
}

class _AISearchButtonState extends State<AISearchButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * 3.14159, // 2π radians = 360 degrees
    ).animate(_animationController);
    
    // Start the continuous rotation
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26.r), // Half of button height for rounded ends
            gradient: LinearGradient(
              colors: const [
                Color(0xFFF75A5A), // Red - 0%
                Color(0xFFE8BC57), // Orange - 16%
                Color(0xFFB1D520), // Yellow-green - 33%
                Color(0xFF74F068), // Green - 51%
                Color(0xFF55F2F2), // Cyan - 65%
                Color(0xFF93A8E6), // Blue - 79%
                Color(0xFFD597E4), // Purple - 89%
                Color(0xFFD58EA1), // Pink - 100%
              ],
              stops: const [0.0, 0.16, 0.33, 0.51, 0.65, 0.79, 0.89, 1.0],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              transform: GradientRotation(_rotationAnimation.value),
            ),
          ),
          padding: EdgeInsets.all(2.w), // Border thickness
          child: Container(
            height: 52.h,
            decoration: BoxDecoration(
              color: context.color.surface,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24.r),
                onTap: widget.onPressed,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Primary color search icon
                      Icon(
                        Icons.search,
                        size: 20.sp,
                        color: context.color.primary,
                      ),
                      SizedBox(width: 12.w),
                      // Primary color text
                      Text(
                        'AI Search Parking',
                        style: TextStyle(
                          color: context.color.primary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // AI sparkle icon
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: const [
                            Color(0xFFE8BC57),
                            Color(0xFF74F068),
                            Color(0xFF55F2F2),
                            Color(0xFF93A8E6),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          transform: GradientRotation(_rotationAnimation.value * 0.3),
                        ).createShader(bounds),
                        child: Icon(
                          Icons.auto_awesome,
                          size: 18.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
