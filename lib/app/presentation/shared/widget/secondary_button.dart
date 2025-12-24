
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecondaryButton extends StatelessWidget {
  final Widget? child;
  final VoidCallback onPressed;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool enabled;

  const SecondaryButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.padding = const EdgeInsets.symmetric(
      horizontal: dimen_24,
      vertical: dimen_12,
    ),
    this.borderRadius = dimen_24,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    // Get the primary color from theme
    final Color primaryColor = context.color.primary;
    final Color backgroundColor = Colors.white.withValues(alpha: 0.9);

    const int disabledBackgroundAlpha = 102; // ~40% opacity
    const int disabledForegroundAlpha = 150; // ~60% opacity
    const int pressedOverlayAlpha = 31;
    const int hoveredOverlayAlpha = 20;

    return OutlinedButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(padding),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
          ),
        ),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return backgroundColor.withAlpha(disabledBackgroundAlpha);
          }
          return backgroundColor;
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return primaryColor.withAlpha(disabledForegroundAlpha);
          }
          return primaryColor;
        }),
        side: WidgetStateProperty.resolveWith<BorderSide>((states) {
          if (states.contains(WidgetState.disabled)) {
            return BorderSide(
              color: primaryColor.withAlpha(disabledForegroundAlpha),
              width: 1,
            );
          }
          return BorderSide(color: primaryColor, width: 1);
        }),
        overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.pressed)) {
            return primaryColor.withAlpha(pressedOverlayAlpha);
          }
          if (states.contains(WidgetState.hovered)) {
            return primaryColor.withAlpha(hoveredOverlayAlpha);
          }
          return null;
        }),
        elevation: WidgetStateProperty.all<double>(
          0,
        ), // No elevation for outlined button
      ),
      onPressed: enabled ? onPressed : null,
      child: child,
    );
  }
}

class SecondaryLoadingButton extends StatelessWidget {
  final Widget? child;
  final VoidCallback onPressed;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool enabled;
  final bool isLoading;
  final Widget? loadingWidget;
  final double loadingSize;

  const SecondaryLoadingButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.padding = const EdgeInsets.symmetric(
      horizontal: dimen_24,
      vertical: dimen_12,
    ),
    this.borderRadius = dimen_8,
    this.enabled = true,
    this.isLoading = false,
    this.loadingWidget,
    this.loadingSize = dimen_20,
  });

  @override
  Widget build(BuildContext context) {
    return SecondaryButton(
      enabled: enabled && !isLoading,
      onPressed: onPressed,
      padding: padding,
      borderRadius: borderRadius,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          child ?? const SizedBox(),
          if (isLoading) ...[
            SizedBox(width: dimen_8.w),
            loadingWidget ?? Loader(size: loadingSize),
          ],
        ],
      ),
    );
  }
}
