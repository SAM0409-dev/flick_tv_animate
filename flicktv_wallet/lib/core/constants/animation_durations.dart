import 'package:flutter/animation.dart';

/// Every animation timing and curve value in one place.
class AnimationDurations {
  AnimationDurations._();

  // ── Shimmer ───────────────────────────────────────────────────────────
  static const Duration shimmerDisplay  = Duration(milliseconds: 1200);
  static const Duration shimmerCycle    = Duration(milliseconds: 1400);

  // ── Wallet entry (0.0 s) ──────────────────────────────────────────────
  static const Duration walletEntry  = Duration(milliseconds: 900);
  static const int      walletDelayMs = 0;

  // ── Brand / logo (0.8 s) ─────────────────────────────────────────────
  static const Duration logoEntry   = Duration(milliseconds: 700);
  static const int      logoDelayMs  = 800;

  // ── Confetti burst (1.5 s) ────────────────────────────────────────────
  static const Duration confettiDuration = Duration(milliseconds: 1200);
  static const int      confettiDelayMs  = 1500;

  // ── Feature cards (2.0 s + 200 ms stagger) ───────────────────────────
  static const Duration featuresEntry   = Duration(milliseconds: 600);
  static const int      featuresDelayMs = 2000;
  static const int      featureStaggerMs = 200;

  // ── CTA button (3.0 s) ────────────────────────────────────────────────
  static const Duration ctaEntry   = Duration(milliseconds: 500);
  static const int      ctaDelayMs  = 3000;

  // ── Secondary action (3.2 s) ─────────────────────────────────────────
  static const Duration secondaryEntry   = Duration(milliseconds: 400);
  static const int      secondaryDelayMs = 3200;

  // ── Looping animations ────────────────────────────────────────────────
  static const Duration pulseDuration = Duration(milliseconds: 2000);
  static const Duration trailDuration = Duration(milliseconds: 3000);

  // ── Card press ────────────────────────────────────────────────────────
  static const Duration cardPress        = Duration(milliseconds: 100);
  static const Duration cardPressRelease = Duration(milliseconds: 200);

  // ── Curves ────────────────────────────────────────────────────────────
  static const Curve walletCurve    = Curves.easeOut;
  static const Curve slideCurve     = Curves.easeOutCubic;
  static const Curve ctaCurve       = Curves.easeOutBack;
  static const Curve fadeCurve      = Curves.easeIn;
  static const Curve shimmerCurve   = Curves.easeInOut;
}
