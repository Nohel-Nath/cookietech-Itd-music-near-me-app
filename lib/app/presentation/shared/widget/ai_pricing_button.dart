
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
  

  
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AIPricingButton extends StatefulWidget {
  final String title;
  final String description;
  final VoidCallback onPressed;
  final Duration animationDuration;

  const AIPricingButton({
    super.key,
    required this.title,
    required this.description,
    required this.onPressed,
    this.animationDuration = const Duration(seconds: 3),
  });

  @override
  State<AIPricingButton> createState() => _AIPricingButtonState();
}

class _AIPricingButtonState extends State<AIPricingButton>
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

  // Public methods to control animation
  void startAnimation() {
    _animationController.repeat();
  }

  void stopAnimation() {
    _animationController.stop();
  }

  void pauseAnimation() {
    _animationController.stop();
  }

  void resumeAnimation() {
    _animationController.repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(dimen_12.r),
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
          padding: EdgeInsets.all(1.w), // Border thickness
          child: Container(
            decoration: BoxDecoration(
              color: context.color.surface,
              borderRadius: BorderRadius.circular(dimen_10.r),
            ),
            padding: EdgeInsets.all(dimen_20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.color.onSurface,
                  ),
                ),
                SizedBox(height: dimen_8.h),
                Text(widget.description, style: context.textTheme.bodyMedium),
                Align(alignment: Alignment.centerRight, child: _buildGradientButton(context)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGradientButton(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(dimen_8.r),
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
          padding: EdgeInsets.all(1.w), // Button border thickness
          child: Container(
            decoration: BoxDecoration(color: lightGrey, borderRadius: BorderRadius.circular(dimen_6.r)),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(dimen_6.r),
                onTap: widget.onPressed,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: dimen_16.w, vertical: dimen_10.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ShaderMask(
                        shaderCallback:
                            (bounds) => LinearGradient(
                              colors: [context.color.primary, const Color(0xFF8B5CF6)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: Icon(Icons.auto_awesome, color: Colors.white, size: dimen_16.sp),
                      ),
                      SizedBox(width: dimen_6.w),
                      ShaderMask(
                        shaderCallback:
                            (bounds) => LinearGradient(
                              colors: [context.color.primary, const Color(0xFF8B5CF6)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: Text(
                          'Generate',
                          style: context.textTheme.bodySmall?.copyWith(color: context.color.primary),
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
