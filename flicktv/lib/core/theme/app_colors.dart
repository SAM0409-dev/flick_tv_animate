import 'package:flutter/material.dart';

/// Centralized color palette for the Flick Wallet brand
class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF00D26A);
  static const Color primaryLight = Color(0xFF33DD88);
  static const Color primaryDark = Color(0xFF00A855);

  // Background
  static const Color background = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF171717);
  static const Color surfaceLight = Color(0xFF1E1E1E);
  static const Color surfaceHighlight = Color(0xFF2A2A2A);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color textTertiary = Color(0xFF757575);

  // Confetti
  static const List<Color> confettiColors = [
    Color(0xFFFFD700), // Gold
    Color(0xFF00E676), // Green
    Color(0xFF448AFF), // Blue
    Color(0xFFFF4081), // Pink
    Color(0xFFFFAB40), // Orange
    Color(0xFFE040FB), // Purple
    Color(0xFF40C4FF), // Light Blue
    Color(0xFFFF6E40), // Deep Orange
  ];

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primaryDark],
  );

  static const List<Color> walletGlow = [
    Color(0x4000D26A),
    Color(0x1000D26A),
    Color(0x0000D26A),
  ];
}