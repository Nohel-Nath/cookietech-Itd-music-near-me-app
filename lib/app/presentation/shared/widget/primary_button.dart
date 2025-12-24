
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart'; // Assuming context.color and context.textTheme work
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';

  

class PrimaryButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final bool enabled;
  final double? height;
  final Color? backgroundColor;

  const PrimaryButton({
    super.key,
    this.text,
    this.onPressed,
    this.padding,
    this.borderRadius = dimen_24,
    this.enabled = true,
    this.child,
    this.height,
    this.backgroundColor,
  }) : assert(
         text != null || child != null,
         'Either text or child must be provided.',
       );

  @override
  Widget build(BuildContext context) {
    // Get the base colors from the theme or use custom color
    final Color primaryColor = backgroundColor ?? context.color.primary;
    final Color onPrimaryColor =
        context.color.onPrimary; // Assumes context.color is ColorScheme

    // Define the desired opacity for the disabled state
    const int disabledBackgroundAlpha = 102; // ~40% opacity (0.4 * 255)
    const int disabledForegroundAlpha = 150; // ~60% opacity for text

    // Define alpha for overlay states
    const int pressedOverlayAlpha = 31; // 31
    const int hoveredOverlayAlpha = 20; // 20

    return ElevatedButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(
          padding ??
              EdgeInsets.symmetric(
                horizontal: dimen_24.w,
                vertical: dimen_12.h,
              ),
        ),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
          ),
        ),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return primaryColor.withAlpha(disabledBackgroundAlpha);
          }
          return primaryColor;
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return onPrimaryColor.withAlpha(disabledForegroundAlpha);
          }
          return onPrimaryColor;
        }),
        // --- Updated Overlay Color ---
        overlayColor: WidgetStateProperty.resolveWith<Color?>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.pressed)) {
            // Use withAlpha for pressed state overlay
            return onPrimaryColor.withAlpha(
              pressedOverlayAlpha,
            ); // Changed from withOpacity
          }
          if (states.contains(WidgetState.hovered)) {
            // Use withAlpha for hovered state overlay
            return onPrimaryColor.withAlpha(
              hoveredOverlayAlpha,
            ); // Changed from withOpacity
          }
          return null; // Defer to default overlay color otherwise
        }),
        // --- End Updated Overlay Color ---
        elevation: WidgetStateProperty.resolveWith<double>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return 0;
          }
          if (states.contains(WidgetState.pressed)) {
            return 8;
          }
          return 6;
        }),
        shadowColor: WidgetStateProperty.all(
          Colors.black.withValues(alpha: 0.3),
        ),
      ),
      onPressed: enabled ? onPressed : null,
      child:
          child ??
          Text(
            text!,
            style: context.textTheme.titleMedium?.copyWith(
              color:
                  Colors
                      .white, // fontWeight: FontWeight.w600, // Uncomment if specific weight is needed
            ),
          ),
    );
  }
}

class PrimaryLoadingButton extends StatelessWidget {
  final Widget? child;
  final VoidCallback onPressed;
  final bool enabled;
  final bool isLoading;
  final Widget? loadingWidget;
  final double loadingSize;

  const PrimaryLoadingButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.enabled = true,
    this.isLoading = false,
    this.loadingWidget,
    this.loadingSize = dimen_20,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      enabled: enabled && !isLoading,
      onPressed: onPressed,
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
