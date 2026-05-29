import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Utility class for responsive design
class ResponsiveUtils {
  ResponsiveUtils._();

  /// Get responsive padding based on screen width
  static EdgeInsets screenPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width > 600) {
      // Tablet
      return EdgeInsets.symmetric(horizontal: width * 0.15);
    } else if (width > 400) {
      // Large phone
      return EdgeInsets.symmetric(horizontal: 32.w);
    } else {
      // Small phone
      return EdgeInsets.symmetric(horizontal: 24.w);
    }
  }

  /// Get responsive wallet size
  static double walletSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width > 600) {
      return 140.w;
    } else if (width > 400) {
      return 120.w;
    } else {
      return 100.w;
    }
  }

  /// Get responsive icon size
  static double iconSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;

    if (width > 600) {
      return baseSize * 1.3;
    } else if (width > 400) {
      return baseSize * 1.1;
    } else {
      return baseSize;
    }
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width > 600;
  }

  /// Get responsive spacing
  static double responsiveSpacing(BuildContext context, double baseSpacing) {
    return baseSpacing.w;
  }
}