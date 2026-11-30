import 'dart:async';

import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors.dart';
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
      AppNavigation.pushReplaceMent(context, AppRoutes.onboarding);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColorLight,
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
                          AppColors.primaryColorLight.withValues(alpha: 0.32),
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
                "البررة",
                style: TextStyle(
                  fontFamily: AppFonts.reqaaFont,
                  color: AppColors.bgColorLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                ),
              ),

              Text(
                "تدبّر · ذكر · عبادة",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldColorLight,
                ),
              ),
              Spacer(flex: 10),
              Text(
                "﴿ إِنَّ ٱلْأَبْرَارَ لَفِى نَعِيمٍ ﴾",
                style: TextStyle(
                  fontFamily: AppFonts.reqaaFont,
                  color: AppColors.bgColorLight,
                  fontSize: 22,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Gap(4.h),
              Text(
                "سورة الانفطار · ١٣",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  color: AppColors.bgColorLight,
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
