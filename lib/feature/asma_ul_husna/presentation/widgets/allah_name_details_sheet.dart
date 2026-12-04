import 'dart:math' as math;

import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_meanings_repo.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/feature/why/presentation/widgets/why_link.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showAllahNameDetailsSheet(BuildContext context, AllahName name) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.card,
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
        border: Border.all(color: context.colors.gold.withValues(alpha: 0.6)),
      ),
    );
    final arabicMeaning = Injection.getIt<AsmaMeaningsRepo>().meaningOf(
      number: name.number,
      arabic: name.arabic,
    );
    // الشيت بيعمل scroll عشان المعنى والأثر ممكن يطوّلوا على الشاشات الصغيرة
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.colors.border,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Gap(16.h),
            Container(
              width: 34.r,
              height: 34.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.gold.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Text(
                toArabicDigits((name.number ?? 0).toString()),
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: context.colors.gold,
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
                          color: context.colors.gold,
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
                color: context.colors.text,
              ),
            ),
            if (arabicMeaning != null) ...[
              Gap(12.h),
              _InfoBlock(
                icon: Icons.lightbulb_outline_rounded,
                title: "المعنى",
                text: arabicMeaning.meaning,
              ),
              Gap(10.h),
              _InfoBlock(
                icon: Icons.favorite_outline_rounded,
                title: "أثر الاسم في حياتك",
                text: arabicMeaning.effect,
              ),
            ],
            Gap(10.h),
            _InfoBlock(
              icon: Icons.translate_rounded,
              title: "بالإنجليزية",
              text: name.meaning ?? "",
              isLtr: true,
            ),
            Gap(6.h),
            const WhyLink(
              label: "ليه أتعلم أسماء الله الحسنى؟",
              articleId: WhyRepo.asmaId,
            ),
            Gap(16.h),
            OutlinedButton.icon(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(
                    text:
                        "${name.arabic}\n${arabicMeaning?.meaning ?? ''}\n${name.transliteration} - ${name.english}\n${name.meaning}",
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
                side: BorderSide(color: context.colors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
              icon: Icon(Icons.copy_rounded, color: context.colors.primary),
              label: Text(
                "نسخ",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontWeight: FontWeight.w800,
                  color: context.colors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({
    required this.icon,
    required this.title,
    required this.text,
    this.isLtr = false,
  });
  final IconData icon;
  final String title;
  final String text;
  final bool isLtr;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.colors.tint,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18.sp, color: context.colors.gold),
              Gap(6.w),
              Text(
                title,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.gold,
                ),
              ),
            ],
          ),
          Gap(6.h),
          Text(
            text,
            textDirection: isLtr ? TextDirection.ltr : null,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: isLtr ? 12.sp : 14.sp,
              height: 1.8,
              color: isLtr ? context.colors.muted : context.colors.text,
            ),
          ),
        ],
      ),
    );
  }
}
