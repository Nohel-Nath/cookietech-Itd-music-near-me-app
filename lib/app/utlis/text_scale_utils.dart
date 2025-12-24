import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextScaleutlis {
  /// Get responsive text size based on screen size and accessibility settings
  static double getResponsiveTextSize(double baseSize) {
    // Get the current text scale factor from system accessibility settings
    final textScaleFactor = ScreenUtil().scaleText;
    
    // Apply responsive scaling with bounds to prevent extremely large or small text
    final scaledSize = baseSize * textScaleFactor;
    
    // Clamp the size to reasonable bounds (70% to 150% of base size)
    return scaledSize.clamp(baseSize * 0.7, baseSize * 1.5);
  }
  
  /// Get responsive font size with .sp scaling and text scale factor
  static double responsiveSp(double size) {
    return getResponsiveTextSize(size.sp);
  }
  
  /// Create a TextStyle with responsive sizing
  static TextStyle createResponsiveTextStyle({
    required double fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontSize: responsiveSp(fontSize),
      fontWeight: fontWeight,
      color: color,
      height: height,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }
  
  /// Get the current text scale factor
  static double getCurrentTextScaleFactor() {
    return ScreenUtil().scaleText;
  }
  
  /// Check if large text accessibility is enabled
  static bool isLargeTextEnabled() {
    return getCurrentTextScaleFactor() > 1.2;
  }
}
