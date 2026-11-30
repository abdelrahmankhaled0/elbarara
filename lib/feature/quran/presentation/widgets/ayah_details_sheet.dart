import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_cubit.dart';
import 'package:flutter/services.dart';
import 'package:elbarara/feature/quran/presentation/widgets/ayah_mutashabihat_tab.dart';
import 'package:elbarara/feature/quran/presentation/widgets/tafsir_tab.dart';
import 'package:elbarara/feature/quran/presentation/widgets/word_meanings_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// بتفتح الـ Bottom Sheet بتاع الآية (التفسير / معاني الكلمات / المتشابهات)
// معمولة كـ function عشان نقدر نستخدمها من الهوم ومن شاشة المصحف بعدين
void showAyahDetailsSheet(
  BuildContext context, {
  required int surah,
  required int ayah,
  required String surahName,
  required String ayahText,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.bgColorLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (context) => BlocProvider(
      create: (context) => AyahDetailsCubit(
        quranRepo: Injection.getIt<QuranRepo>(),
        surah: surah,
        ayah: ayah,
      )..getTafsir(),
      child: AyahDetailsSheet(surahName: surahName, ayahText: ayahText),
    ),
  );
}

class AyahDetailsSheet extends StatelessWidget {
  const AyahDetailsSheet({
    super.key,
    required this.surahName,
    required this.ayahText,
  });
  final String surahName;
  final String ayahText;

  @override
  Widget build(BuildContext context) {
    final cubit = AyahDetailsCubit.get(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (context, scrollController) => SingleChildScrollView(
        controller: scrollController,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
        child: Column(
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
            Row(
              children: [
                Container(
                  width: 30.r,
                  height: 30.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.goldColorLight.withValues(alpha: 0.15),
                    border: Border.all(color: AppColors.goldColorLight),
                  ),
                  child: Text(
                    toArabicDigits(cubit.ayah.toString()),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: AppColors.goldColorLight,
                    ),
                  ),
                ),
                Gap(8.w),
                Expanded(
                  child: Text(
                    "سورة $surahName · الآية ${toArabicDigits(cubit.ayah.toString())}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColorLight,
                    ),
                  ),
                ),
                // نسخ الآية
                IconButton(
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(
                        text:
                            "$ayahText\n[سورة $surahName: ${toArabicDigits(cubit.ayah.toString())}]",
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
                  icon: Icon(
                    Icons.copy_rounded,
                    size: 20.sp,
                    color: AppColors.lightColorLight,
                  ),
                ),
                // تشغيل الآية دي بس بصوت القارئ المختار
                GestureDetector(
                  onTap: () => QuranAudioCubit.get(context).playAyahs(
                    cubit.surah,
                    surahName,
                    startAyah: cubit.ayah,
                    onlyOneAyah: true,
                  ),
                  child: Container(
                    width: 34.r,
                    height: 34.r,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColorLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.textOnCard,
                    ),
                  ),
                ),
              ],
            ),
            Gap(12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: AppColors.shadowColorLight,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                ayahText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 22.sp,
                  height: 2,
                  color: AppColors.textColorLight,
                ),
              ),
            ),
            Gap(12.h),
            BlocBuilder<AyahDetailsCubit, AyahDetailsStates>(
              builder: (context, state) {
                return Column(
                  children: [
                    SegmentedTabs(
                      tabs: const ["التفسير", "معاني الكلمات", "المتشابهات"],
                      currentIndex: cubit.currentTab,
                      onChanged: cubit.changeTab,
                    ),
                    Gap(12.h),
                    switch (cubit.currentTab) {
                      0 => TafsirTab(state: state),
                      1 => WordMeaningsTab(state: state),
                      _ => AyahMutashabihatTab(state: state),
                    },
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
