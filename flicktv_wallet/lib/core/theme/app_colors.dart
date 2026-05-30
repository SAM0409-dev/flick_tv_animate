import 'package:flutter/material.dart';

/// Central color palette for Flick Wallet.
class AppColors {
  AppColors._();

  // ── Base surfaces ──────────────────────────────────────────────────────
  static const Color background    = Color(0xFF0A0A0A);
  static const Color surface       = Color(0xFF171717);
  static const Color surfaceVariant= Color(0xFF1F1F1F);

  // ── Brand green ───────────────────────────────────────────────────────
  static const Color primary       = Color(0xFF00D26A);
  static const Color primaryDark   = Color(0xFF00A854);
  static const Color primaryLight  = Color(0xFF33DB83);

  // ── Text ──────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color textTertiary  = Color(0xFF616161);

  // ── Accents ───────────────────────────────────────────────────────────
  static const Color gold          = Color(0xFFFFD700);
  static const Color border        = Color(0xFF2A2A2A);
  static const Color glowGreen     = Color(0x3300D26A);
  static const Color glowGreenStrong = Color(0x6600D26A);

  // ── Confetti palette (8 colours) ──────────────────────────────────────
  static const List<Color> confettiColors = [
    Color(0xFFFFD700), // Gold
    Color(0xFF00D26A), // Green
    Color(0xFF2979FF), // Blue
    Color(0xFFFF4081), // Pink
    Color(0xFFFF6D00), // Orange
    Color(0xFFAA00FF), // Purple
    Color(0xFF00B0FF), // Light Blue
    Color(0xFFFF3D00), // Deep Orange
  ];

  // ── Gradients ─────────────────────────────────────────────────────────
  static const LinearGradient walletGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00D26A), Color(0xFF00A854), Color(0xFF007A3D)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E1E1E), Color(0xFF141414)],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF00D26A), Color(0xFF00A854)],
  );

  static const LinearGradient iconGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00D26A), Color(0xFF007A3D)],
  );

  static const LinearGradient rupeeBadgeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD700), Color(0xFFFF8C00)],
  );

  static const RadialGradient glowGradient = RadialGradient(
    colors: [Color(0x4400D26A), Color(0x0000D26A)],
    radius: 0.8,
  );
}
