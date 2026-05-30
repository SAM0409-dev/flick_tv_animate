import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../models/feature_model.dart';

/// Glass-morphism feature card with press scale animation.
class EnhancedFeatureCard extends StatefulWidget {
  final FeatureModel feature;

  const EnhancedFeatureCard({super.key, required this.feature});

  @override
  State<EnhancedFeatureCard> createState() => _EnhancedFeatureCardState();
}

class _EnhancedFeatureCardState extends State<EnhancedFeatureCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressCtrl;
  late final Animation<double>   _pressScale;
  late final Animation<double>   _arrowOpacity;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: AnimationDurations.cardPress,
      reverseDuration: AnimationDurations.cardPressRelease,
    );
    _pressScale = Tween<double>(
      begin: 1.0,
      end:   AppConstants.cardPressScale,
    ).animate(CurvedAnimation(parent: _pressCtrl, curve: Curves.easeOut));

    _arrowOpacity = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _pressCtrl, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    HapticFeedback.selectionClick();
    _pressCtrl.forward();
  }

  void _onTapUp(TapUpDetails _) => _pressCtrl.reverse();
  void _onTapCancel()           => _pressCtrl.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:  _onTapDown,
      onTapUp:    _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _pressCtrl,
        builder: (_, child) => Transform.scale(
          scale: _pressScale.value,
          child: child,
        ),
        child: _CardBody(
          feature:      widget.feature,
          arrowOpacity: _arrowOpacity,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card body — const-safe inner widget
// ---------------------------------------------------------------------------
class _CardBody extends StatelessWidget {
  final FeatureModel       feature;
  final Animation<double>  arrowOpacity;

  const _CardBody({required this.feature, required this.arrowOpacity});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.radiusLG.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 16.0.w,
            vertical:   14.0.h,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end:   Alignment.bottomRight,
              colors: [Color(0xFF1E1E1E), Color(0xFF131313)],
            ),
            borderRadius: BorderRadius.circular(AppConstants.radiusLG.r),
            border: Border.all(
              color: AppColors.border,
              width: AppConstants.cardBorderWidth,
            ),
          ),
          child: Row(
            children: [
              // Icon container with gradient border
              _IconContainer(feature: feature),

              SizedBox(width: 14.0.w),

              // Texts
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(feature.title,    style: AppTypography.titleMedium),
                    SizedBox(height: 3.0.h),
                    Text(feature.subtitle, style: AppTypography.bodySmall),
                  ],
                ),
              ),

              // Arrow that appears on press
              AnimatedBuilder(
                animation: arrowOpacity,
                builder: (_, __) => Opacity(
                  opacity: arrowOpacity.value,
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size:  14.0.w,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconContainer extends StatelessWidget {
  final FeatureModel feature;
  const _IconContainer({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  AppConstants.cardIconSize.w,
      height: AppConstants.cardIconSize.w,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end:   Alignment.bottomRight,
          colors: [
            feature.iconColor.withOpacity(0.25),
            feature.iconColor.withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusMD.r),
        border: Border.all(
          color: feature.iconColor.withOpacity(0.35),
          width: 1.0,
        ),
      ),
      child: Icon(
        feature.icon,
        size:  22.0.w,
        color: feature.iconColor,
      ),
    );
  }
}
