import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/confetti_painter.dart';

/// Wallet section combining the wallet icon and confetti effect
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
          // Confetti effect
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

          // Wallet icon with scale animation
          ScaleTransition(
            scale: walletAnimation,
            child: Container(
              width: walletSize,
              height: walletSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    AppColors.primary.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 80,
                    spreadRadius: 20,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Wallet icon
                  Icon(
                    Icons.account_balance_wallet_rounded,
                    size: walletSize * 0.5,
                    color: Colors.white,
                  ),

                  // Rupee badge
                  Positioned(
                    top: walletSize * 0.28,
                    right: walletSize * 0.2,
                    child: Container(
                      width: walletSize * 0.22,
                      height: walletSize * 0.22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.primaryGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.5),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          rupeeSymbol,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: walletSize * 0.12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}