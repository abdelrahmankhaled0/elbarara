import 'dart:async';

import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/app_images.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
      // أول مرة بس بنروح للـ onboarding، بعد كده على الرئيسية على طول
      final hasSeenOnboarding =
          Injection.getIt<UserSettingsService>().hasSeenOnboarding;
      AppNavigation.pushReplaceMent(
        context,
        hasSeenOnboarding ? AppRoutes.layout : AppRoutes.onboarding,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.primary,
      body: Center(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(flex: 8),
              Stack(
                children: [
                  Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          context.colors.primary.withValues(alpha: 0.32),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Image(
                    width: 240,
                    height: 240,
                    image: AssetImage(AppImages.logo),
                  ),
                ],
              ),
              Spacer(flex: 1),
              Text(
                "تدبّر · ذكر · عبادة",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: context.colors.gold,
                ),
              ),
              Spacer(flex: 10),
              Text(
                "﴿ إِنَّ ٱلْأَبْرَارَ لَفِى نَعِيمٍ ﴾",
                style: TextStyle(
                  fontFamily: AppFonts.reqaaFont,
                  color: context.colors.onCard,
                  fontSize: 22,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Gap(4.h),
              Text(
                "سورة الانفطار · ١٣",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  color: context.colors.onCard,
                ),
              ),
              Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
