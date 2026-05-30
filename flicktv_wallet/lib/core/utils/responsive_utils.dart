import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive sizing helpers.
class ResponsiveUtils {
  ResponsiveUtils._();

  static bool isSmallPhone(BuildContext context) =>
      MediaQuery.of(context).size.height < 700;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide >= 600;

  static double walletContainerSize(BuildContext context) {
    if (isTablet(context)) return 200.0.w;
    if (isSmallPhone(context)) return 180.0.w;
    return 220.0.w;
  }

  static double walletBoxSize(BuildContext context) {
    if (isTablet(context)) return 130.0.w;
    if (isSmallPhone(context)) return 88.0.w;
    return 100.0.w;
  }

  static double sectionSpacing(BuildContext context) =>
      isSmallPhone(context) ? 16.0.h : 24.0.h;

  static double topPadding(BuildContext context) =>
      isSmallPhone(context) ? 36.0.h : 56.0.h;

  static double horizontalPadding(BuildContext context) =>
      isTablet(context) ? 48.0.w : 24.0.w;
}
