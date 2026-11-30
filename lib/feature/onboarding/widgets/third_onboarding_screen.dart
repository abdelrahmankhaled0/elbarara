import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/data/third_onboarding_screen_model.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ThirdOnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.heightOf(context) * 0.35.r,

          child: GridView.builder(
            itemCount: data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.r,
              mainAxisSpacing: 16.r,
            ),
            itemBuilder: (context, index) {
              var item = data[index];
              return Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: index == 1 || index == 2
                      ? context.colors.card
                      : context.colors.primary,
                  border: Border.all(color: context.colors.border),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 30.r,
                      color: index == 1 || index == 2
                          ? context.colors.gold
                          : Colors.white,
                    ),
                    Gap(8),
                    Text(
                      item.lable,
                      style: TextStyle(
                        color: index == 1 || index == 2
                            ? context.colors.text
                            : Colors.white,

                        fontFamily: AppFonts.cairoFont,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Spacer(flex: 1),
        Text(
          "أدوات المسلم الشاملة",
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 26.sp,
            fontWeight: FontWeight.bold,
            color: context.colors.text,
          ),
        ),
        Gap(8),
        Text(
          "مواقيت الصلاة، بوصلة القبلة، حاسبة الزكاة، والتقويم الهجري في تطبيق واحد.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: context.colors.muted,
            fontFamily: AppFonts.cairoFont,
            fontWeight: FontWeight.normal,
            fontSize: 15.sp,
            height: 1.5,
          ),
        ),
        Spacer(flex: 1),
      ],
    );
  }
}
