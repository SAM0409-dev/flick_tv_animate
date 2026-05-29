import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../models/feature_model.dart';

class EnhancedFeatureCard extends StatefulWidget {
  final FeatureModel feature;
  final Animation<double> slideAnimation;
  final Animation<double> fadeAnimation;

  const EnhancedFeatureCard({
    super.key,
    required this.feature,
    required this.slideAnimation,
    required this.fadeAnimation,
  });

  @override
  State<EnhancedFeatureCard> createState() => _EnhancedFeatureCardState();
}

class _EnhancedFeatureCardState extends State<EnhancedFeatureCard>
    with TickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _hoverAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _hoverAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.slideAnimation,
        widget.fadeAnimation,
        _hoverAnimation,
      ]),
      builder: (context, child) {
        final slideValue = widget.slideAnimation.value;
        final fadeValue = widget.fadeAnimation.value;
        final hoverValue = _hoverAnimation.value;

        return Opacity(
          opacity: fadeValue,
          child: Transform.translate(
            offset: Offset(0, slideValue),
            child: GestureDetector(
              onTapDown: (_) {
                setState(() => _isPressed = true);
                _hoverController.forward();
              },
              onTapUp: (_) {
                setState(() => _isPressed = false);
                _hoverController.reverse();
              },
              onTapCancel: () {
                setState(() => _isPressed = false);
                _hoverController.reverse();
              },
              child: Transform.scale(
                scale: _isPressed ? 0.98 : 1.0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h), // Reduced padding
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.surface.withOpacity(0.9),
                        AppColors.surface.withOpacity(0.6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.05 + (hoverValue * 0.1)),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                      if (hoverValue > 0)
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.1 * hoverValue),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44.w, // Slightly smaller
                        height: 44.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.primary.withOpacity(0.15 + (hoverValue * 0.1)),
                              AppColors.primary.withOpacity(0.05),
                            ],
                          ),
                          border: Border.all(
                            color: AppColors.primary.withOpacity(0.2 + (hoverValue * 0.3)),
                            width: 1.5,
                          ),
                        ),
                        child: Icon(
                          widget.feature.icon,
                          color: AppColors.primary,
                          size: 22.w,
                        ),
                      ),

                      SizedBox(width: 14.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.feature.title,
                              style: AppTypography.featureTitle.copyWith(
                                fontSize: 14.sp, // Slightly smaller
                                color: Colors.white.withOpacity(0.9 + (hoverValue * 0.1)),
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              widget.feature.subtitle,
                              style: AppTypography.featureSubtitle.copyWith(
                                fontSize: 12.sp, // Slightly smaller
                                color: AppColors.textSecondary.withOpacity(
                                  0.7 + (hoverValue * 0.3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}