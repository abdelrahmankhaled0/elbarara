import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

void showAllahNameDetailsSheet(BuildContext context, AllahName name) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.cardColorLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (context) => AllahNameDetailsSheet(name: name),
  );
}

class AllahNameDetailsSheet extends StatelessWidget {
  const AllahNameDetailsSheet({super.key, required this.name});
  final AllahName name;

  @override
  Widget build(BuildContext context) {
    final emblemSize = 130.r;
    // النجمة الثمانية بتاعة الـ Emblem: مربعين واحد منهم ملفوف ٤٥ درجة
    final square = Container(
      width: emblemSize * 0.72,
      height: emblemSize * 0.72,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.goldColorLight.withValues(alpha: 0.6),
        ),
      ),
    );
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.borderColorLight,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Gap(16.h),
            Container(
              width: 34.r,
              height: 34.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.goldColorLight.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Text(
                toArabicDigits((name.number ?? 0).toString()),
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldColorLight,
                ),
              ),
            ),
            Gap(8.h),
            SizedBox(
              width: emblemSize,
              height: emblemSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  square,
                  Transform.rotate(angle: math.pi / 4, child: square),
                  FittedBox(
                    child: Padding(
                      padding: EdgeInsets.all(18.r),
                      child: Text(
                        name.arabic ?? "",
                        style: TextStyle(
                          fontFamily: AppFonts.amiriFont,
                          fontSize: 38.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.goldColorLight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(12.h),
            Text(
              "${name.transliteration ?? ''} · ${name.english ?? ''}",
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.textColorLight,
              ),
            ),
            Gap(12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: AppColors.shadowColorLight,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 18.sp,
                        color: AppColors.goldColorLight,
                      ),
                      Gap(6.w),
                      Text(
                        "المعنى",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.goldColorLight,
                        ),
                      ),
                    ],
                  ),
                  Gap(6.h),
                  Text(
                    name.meaning ?? "",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      height: 1.8,
                      color: AppColors.textColorLight,
                    ),
                  ),
                ],
              ),
            ),
            Gap(16.h),
            OutlinedButton.icon(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(
                    text:
                        "${name.arabic}\n${name.transliteration} - ${name.english}\n${name.meaning}",
                  ),
                );
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        "تم النسخ",
                        style: TextStyle(fontFamily: AppFonts.cairoFont),
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.borderColorLight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
              icon: Icon(
                Icons.copy_rounded,
                color: AppColors.primaryColorLight,
              ),
              label: Text(
                "نسخ",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColorLight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
