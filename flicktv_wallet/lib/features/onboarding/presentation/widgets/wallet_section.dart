import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/confetti_painter.dart';
import 'enhanced_wallet.dart';

/// Stacks the confetti CustomPaint behind / around the EnhancedWallet.
class WalletSection extends StatelessWidget {
  final Animation<double> walletScale;
  final Animation<double> walletOpacity;
  final Animation<double> confettiProgress;

  const WalletSection({
    super.key,
    required this.walletScale,
    required this.walletOpacity,
    required this.confettiProgress,
  });

  @override
  Widget build(BuildContext context) {
    final containerSize = ResponsiveUtils.walletContainerSize(context);

    return SizedBox(
      width:  containerSize,
      height: containerSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ── Confetti burst ──────────────────────────────────────────
          AnimatedBuilder(
            animation: confettiProgress,
            builder: (_, __) => CustomPaint(
              size: Size(containerSize, containerSize),
              painter: ConfettiPainter(progress: confettiProgress.value),
            ),
          ),

          // ── Wallet with scale + opacity entry ───────────────────────
          AnimatedBuilder(
            animation: Listenable.merge([walletScale, walletOpacity]),
            builder: (_, child) => Opacity(
              opacity: walletOpacity.value.clamp(0.0, 1.0),
              child: Transform.scale(
                scale: walletScale.value,
                child: child,
              ),
            ),
            child: const EnhancedWallet(),
          ),
        ],
      ),
    );
  }
}
