import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class FirstOnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 48).r,
          decoration: BoxDecoration(
            color: AppColors.primaryColorLight,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              Text(
                "ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ",
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontWeight: FontWeight.normal,
                  fontSize: 30.sp,
                  color: AppColors.bgColorLight,
                  height: 2.h,
                ),
              ),
              Gap(4.h),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 80.h,
                      decoration: BoxDecoration(
                        color: AppColors.bgColorLight.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.borderColorLight),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "رَبِّ",
                            style: TextStyle(
                              fontFamily: AppFonts.amiriFont,
                              color: AppColors.bgColorLight,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          Gap(4.h),
                          Text(
                            "المالك المربّي",
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              color: AppColors.goldColorLight,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Expanded(
                    child: Container(
                      height: 80.h,
                      decoration: BoxDecoration(
                        color: AppColors.bgColorLight.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.borderColorLight),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ٱلْحَمْدُ",
                            style: TextStyle(
                              fontFamily: AppFonts.amiriFont,
                              color: AppColors.bgColorLight,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          Gap(4.h),
                          Text(
                            "الثناء الكامل",
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              color: AppColors.goldColorLight,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(8.w),

                  Expanded(
                    child: Container(
                      height: 80.h,
                      decoration: BoxDecoration(
                        color: AppColors.bgColorLight.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.borderColorLight),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ٱلْعَٰلَمِينَ",
                            style: TextStyle(
                              fontFamily: AppFonts.amiriFont,
                              color: AppColors.bgColorLight,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          Gap(4.h),
                          Text(
                            "كل المخلوقات",
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              color: AppColors.goldColorLight,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Gap(16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Chip(
                    backgroundColor: AppColors.goldColorLight.withValues(
                      alpha: 0.20,
                    ),
                    padding: EdgeInsets.all(2.r),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16).r,
                      side: BorderSide(color: Colors.transparent),
                    ),
                    label: Text(
                      "تفسير",
                      style: TextStyle(
                        color: AppColors.goldColorLight,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppFonts.cairoFont,
                      ),
                    ),
                  ),
                  Chip(
                    backgroundColor: Color(0XFFE2C25A).withValues(alpha: 0.20),
                    padding: EdgeInsets.all(2.r),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16).r,
                      side: BorderSide(color: Colors.transparent),
                    ),
                    label: Text(
                      "معاني الكلمات",
                      style: TextStyle(
                        color: AppColors.goldColorLight,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppFonts.cairoFont,
                      ),
                    ),
                  ),
                  Chip(
                    backgroundColor: Color(0XFFE2C25A).withValues(alpha: 0.2),
                    padding: EdgeInsets.all(2.r),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16).r,
                      side: BorderSide(color: Colors.transparent),
                    ),
                    label: Text(
                      "متشابهات",
                      style: TextStyle(
                        color: AppColors.goldColorLight,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppFonts.cairoFont,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Spacer(flex: 2.bitLength),
        Text(
          "القرآن والتدبّر",
          style: TextStyle(
            color: AppColors.textColorLight,
            fontWeight: FontWeight.bold,
            fontFamily: AppFonts.cairoFont,
            fontSize: 26.sp,
          ),
        ),
        Text(
          "اقرأ المصحف، وتدبّر معاني الكلمات كلمةً كلمة،",
          style: TextStyle(
            color: AppColors.lightColorLight,
            fontSize: 15.sp,
            fontWeight: FontWeight.normal,
            fontFamily: AppFonts.cairoFont,
            height: 2.h,
          ),
        ),
        Text(
          "وطالع التفسير ومتشابهات الآيات في مكان واحد.",
          style: TextStyle(
            color: AppColors.lightColorLight,
            fontSize: 15.sp,
            fontWeight: FontWeight.normal,
            fontFamily: AppFonts.cairoFont,
            height: 1.h,
          ),
        ),
        Spacer(flex: 4.bitLength),
      ],
    );
  }
}
