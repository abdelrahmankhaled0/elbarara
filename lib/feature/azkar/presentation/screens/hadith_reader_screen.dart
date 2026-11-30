import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/azkar_names.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/hadith.dart';
import 'package:elbarara/feature/home/presentation/widgets/hadith_collection_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// قارئ الحديث: النص كامل + الترجمة + نسخ
// مفيهوش Cubit لأنه بيعرض الحديث اللي اتبعت له بس (مفيش API calls)
class HadithReaderScreen extends StatelessWidget {
  const HadithReaderScreen({super.key, required this.hadith});
  final Hadith hadith;

  @override
  Widget build(BuildContext context) {
    final collection = hadithCollectionName(hadith.collection);
    final number = toArabicDigits((hadith.hadithnumber ?? 0).toString());
    final grade = hadithGradeName(hadith.grade?.toString());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: collection,
              subtitle: "حديث رقم $number",
              trailing: IconButton(
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(
                      text: "${hadith.arabic}\n[$collection - $number]",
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
                icon: Icon(Icons.copy_rounded, color: context.colors.primary),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(18.r),
                      decoration: BoxDecoration(
                        color: context.colors.paper,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: context.colors.gold,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        children: [
                          if (grade != null)
                            Container(
                              margin: EdgeInsets.only(bottom: 10.h),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.gold.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                grade,
                                style: TextStyle(
                                  fontFamily: AppFonts.cairoFont,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: context.colors.gold,
                                ),
                              ),
                            ),
                          Text(
                            hadith.arabic ?? "",
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: AppFonts.amiriFont,
                              fontSize: 20.sp,
                              height: 2.1,
                              color: context.colors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (hadith.english != null) ...[
                      Gap(12.h),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.translate_rounded,
                                  size: 16.sp,
                                  color: context.colors.gold,
                                ),
                                Gap(6.w),
                                Text(
                                  "الترجمة",
                                  style: TextStyle(
                                    fontFamily: AppFonts.cairoFont,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w800,
                                    color: context.colors.gold,
                                  ),
                                ),
                              ],
                            ),
                            Gap(8.h),
                            Text(
                              hadith.english!,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                fontFamily: AppFonts.cairoFont,
                                fontSize: 13.sp,
                                height: 1.7,
                                color: context.colors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
