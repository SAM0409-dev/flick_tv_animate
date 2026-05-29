import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/confetti_painter.dart';
import 'enhanced_wallet.dart';

/// Updated wallet section using the enhanced wallet component
class WalletSection extends StatelessWidget {
  final Animation<double> walletAnimation;
  final Animation<double> confettiProgress;
  final String rupeeSymbol;

  const WalletSection({
    super.key,
    required this.walletAnimation,
    required this.confettiProgress,
    required this.rupeeSymbol,
  });

  @override
  Widget build(BuildContext context) {
    final walletSize = ResponsiveUtils.walletSize(context);

    return SizedBox(
      width: walletSize * 2,
      height: walletSize * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Enhanced confetti effect
          AnimatedBuilder(
            animation: confettiProgress,
            builder: (context, child) {
              return CustomPaint(
                painter: ConfettiPainter(
                  progress: confettiProgress.value,
                  center: Offset(walletSize, walletSize),
                ),
                size: Size(walletSize * 2, walletSize * 2),
              );
            },
          ),

          // Enhanced wallet with glow and particle trails
          EnhancedWallet(
            scaleAnimation: walletAnimation,
            rupeeSymbol: rupeeSymbol,
            onAnimationComplete: () {
              // Wallet animation complete - can add callbacks here
            },
          ),
        ],
      ),
    );
  }
}