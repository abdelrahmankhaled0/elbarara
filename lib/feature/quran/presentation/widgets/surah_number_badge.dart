import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// رقم السورة جوّه نجمة ثمانية (مربعين فوق بعض واحد منهم ملفوف ٤٥ درجة)
class SurahNumberBadge extends StatelessWidget {
  const SurahNumberBadge({super.key, required this.number});
  final int number;

  @override
  Widget build(BuildContext context) {
    final size = 38.r;
    final square = Container(
      width: size * 0.78,
      height: size * 0.78,
      decoration: BoxDecoration(
        color: AppColors.shadowColorLight,
        border: Border.all(color: AppColors.primaryColorLight, width: 1),
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          square,
          Transform.rotate(angle: math.pi / 4, child: square),
          Text(
            toArabicDigits(number.toString()),
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColorLight,
            ),
          ),
        ],
      ),
    );
  }
}
