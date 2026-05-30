import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';

class FlickWalletApp extends StatelessWidget {
  const FlickWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Samarth',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          home: const OnboardingPage(),
        );
      },
    );
  }
}
