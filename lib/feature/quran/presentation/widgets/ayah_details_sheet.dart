import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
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
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/mark_ayah_sheet.dart';
import 'package:elbarara/feature/topics/presentation/widgets/tadabbur_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// بتفتح الـ Bottom Sheet بتاع الآية (التفسير / معاني الكلمات / المتشابهات)
// معمولة كـ function عشان نقدر نستخدمها من الهوم ومن شاشة المصحف بعدين
// بترجع Future بيخلص لما الشيت يتقفل (عشان الشاشة تحدّث العلامات)
Future<void> showAyahDetailsSheet(
  BuildContext context, {
  required int surah,
  required int ayah,
  required String surahName,
  required String ayahText,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.bg,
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
                color: context.colors.border,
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
                    color: context.colors.gold.withValues(alpha: 0.15),
                    border: Border.all(color: context.colors.gold),
                  ),
                  child: Text(
                    toArabicDigits(cubit.ayah.toString()),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.gold,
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
                      color: context.colors.text,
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
                    color: context.colors.muted,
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
                      color: context.colors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: context.colors.onCard,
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
                color: context.colors.tint,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                ayahText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 22.sp,
                  height: 2,
                  color: context.colors.text,
                ),
              ),
            ),
            Gap(10.h),
            _AyahMarkActions(
              surah: cubit.surah,
              ayah: cubit.ayah,
              surahName: surahName,
              ayahText: ayahText,
            ),
            Gap(12.h),
            BlocBuilder<AyahDetailsCubit, AyahDetailsStates>(
              builder: (context, state) {
                return Column(
                  children: [
                    SegmentedTabs(
                      tabs: const ["التفسير", "الكلمات", "المتشابهات", "تدبّر"],
                      currentIndex: cubit.currentTab,
                      onChanged: cubit.changeTab,
                    ),
                    Gap(12.h),
                    switch (cubit.currentTab) {
                      0 => TafsirTab(state: state),
                      1 => WordMeaningsTab(state: state),
                      2 => AyahMutashabihatTab(state: state),
                      _ => TadabburTab(
                        surah: cubit.surah,
                        ayah: cubit.ayah,
                        surahName: surahName,
                        ayahText: ayahText,
                      ),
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

// زرارين: "وقفت هنا" (علامة القراءة) و"علّم للتدبر" (تاجز وملاحظة)
class _AyahMarkActions extends StatefulWidget {
  const _AyahMarkActions({
    required this.surah,
    required this.ayah,
    required this.surahName,
    required this.ayahText,
  });
  final int surah;
  final int ayah;
  final String surahName;
  final String ayahText;

  @override
  State<_AyahMarkActions> createState() => _AyahMarkActionsState();
}

class _AyahMarkActionsState extends State<_AyahMarkActions> {
  final QuranRepo _quranRepo = Injection.getIt<QuranRepo>();
  final TadabburRepo _tadabburRepo = Injection.getIt<TadabburRepo>();

  bool get _isReadingMark {
    final mark = _quranRepo.readingMark;
    return mark?.surah == widget.surah && mark?.ayah == widget.ayah;
  }

  bool get _isTadabburMarked =>
      _tadabburRepo.isMarked(widget.surah, widget.ayah);

  Future<void> _toggleReadingMark() async {
    final messenger = ScaffoldMessenger.of(context);
    final wasMarked = _isReadingMark;
    if (wasMarked) {
      await _quranRepo.clearReadingMark();
    } else {
      await _quranRepo.setReadingMark(widget.surah, widget.ayah);
    }
    if (!mounted) return;
    setState(() {});
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            wasMarked
                ? "تم إزالة علامة القراءة"
                : "تم حفظ مكان قراءتك، هتلاقيه في فهرس المصحف",
            style: TextStyle(fontFamily: AppFonts.cairoFont),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _openTadabbur() async {
    await showMarkAyahSheet(
      context,
      surah: widget.surah,
      ayah: widget.ayah,
      surahName: widget.surahName,
      ayahText: widget.ayahText,
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            icon: _isReadingMark
                ? Icons.where_to_vote_rounded
                : Icons.where_to_vote_outlined,
            label: _isReadingMark ? "علامة القراءة هنا" : "وقفت هنا",
            isActive: _isReadingMark,
            onTap: _toggleReadingMark,
          ),
        ),
        Gap(8.w),
        Expanded(
          child: _ActionButton(
            icon: _isTadabburMarked
                ? Icons.bookmark_rounded
                : Icons.bookmark_add_outlined,
            label: _isTadabburMarked ? "معلّمة للتدبر" : "علّم للتدبر",
            isActive: _isTadabburMarked,
            onTap: _openTadabbur,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? context.colors.gold : context.colors.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isActive
              ? context.colors.gold.withValues(alpha: 0.15)
              : context.colors.card,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: isActive ? color : context.colors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18.sp, color: color),
            Gap(6.w),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
