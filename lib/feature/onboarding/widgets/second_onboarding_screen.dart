import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/widgets/tasbih_ring_painter.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SecondOnboardingScreen extends StatelessWidget {
  const SecondOnboardingScreen({
    super.key,
    this.size = 200,
    this.number = '٣٣',
    this.label = 'سبحان الله',
  });

  final double size;
  final String number, label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12).r,

      child: Column(
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: TasbihRingPainter(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    number,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      color: AppColors.primaryColorLight,
                      fontSize: size * 0.25.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontWeight: FontWeight.normal,
                      color: AppColors.lightColorLight,
                      fontSize: 18.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Spacer(flex: 1),
          Container(
            padding: EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColorLight),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0XFFF4EDDC),
                child: Icon(
                  Icons.format_quote_rounded,
                  size: 16.r,

                  color: AppColors.goldColorLight,
                ),
              ),
              title: Text(
                "ٱلْكَلِمَةُ ٱلطَّيِّبَةُ صَدَقَةٌ",
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 21.sp,
                  fontWeight: FontWeight.normal,
                  color: AppColors.textColorLight,
                ),
              ),
              trailing: Text(
                "البخاري",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColorLight,
                ),
              ),
            ),
          ),
          Spacer(flex: 4),
          Text(
            "الأذكار والأدعية والسنن",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textColorLight,
            ),
          ),
          Gap(8),
          Text(
            textAlign: TextAlign.center,
            "ورد يومي يرافقك، مع مسبحة إلكترونية ومكتبة أحاديث موثقة من أمهات كتب السنة.",
            style: TextStyle(
              color: AppColors.lightColorLight,
              fontFamily: AppFonts.cairoFont,
              fontWeight: FontWeight.normal,
              fontSize: 15.sp,
              height: 1.5,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    );
  }
}
