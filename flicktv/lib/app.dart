import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';

class FlickWalletApp extends StatelessWidget {
  const FlickWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone X design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flick Wallet',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          home: const OnboardingPage(),
          builder: (context, widget) {
            // Ensure proper scaling
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              child: widget ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}