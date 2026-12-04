import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_meanings_repo.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/widgets/allah_name_details_sheet.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/widgets/app_skeleton.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:elbarara/feature/home/presentation/widgets/daily_touch_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/hadith_collection_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/home/presentation/widgets/full_text_sheet.dart';
import 'package:elbarara/feature/quran/presentation/widgets/ayah_details_sheet.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/mark_ayah_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DailyTouchesSection extends StatefulWidget {
  const DailyTouchesSection({super.key});

  @override
  State<DailyTouchesSection> createState() => _DailyTouchesSectionState();
}

class _DailyTouchesSectionState extends State<DailyTouchesSection> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      // الجزء ده بيتبني من جديد بس لما حالة "لمسات اليوم" تتغير
      buildWhen: (previous, current) =>
          current is HomeGetDailyTouchesLoadingState ||
          current is HomeGetDailyTouchesSuccessState ||
          current is HomeGetDailyTouchesErrorState ||
          current is HomeToggleAyahBookmarkState,
      builder: (context, state) {
        final cubit = HomeCubit.get(context);

        if (state is HomeGetDailyTouchesErrorState) {
          return _ErrorCard(onRetry: cubit.getDailyTouches);
        }

        final isLoading =
            state is! HomeGetDailyTouchesSuccessState &&
            state is! HomeToggleAyahBookmarkState;
        final ayah = cubit.ayahResponse?.data;
        final hadith = cubit.hadithResponse?.data;
        final dua = cubit.duaResponse?.data;
        final allahName = cubit.allahNameResponse?.data?.name;

        final duaSubtitle = (dua?.repeat ?? 1) > 1
            ? "يُكرر ${toArabicDigits(dua!.repeat.toString())} مرة"
            : "";
        void openHadith() =>
            AppNavigation.push(context, AppRoutes.hadithReader, extra: hadith);
        void openDua() => showFullTextSheet(
          context,
          title: "دعاء اليوم",
          text: dua?.arabic ?? "",
          subtitle: duaSubtitle,
        );

        final allahNameMeaning = Injection.getIt<AsmaMeaningsRepo>()
            .meaningOf(number: allahName?.number, arabic: allahName?.arabic)
            ?.meaning;
        final whyOfDay = Injection.getIt<WhyRepo>().articleOfDay();
        void openWhy() => AppNavigation.push(
          context,
          AppRoutes.whyArticle,
          extra: whyOfDay?.id,
        );

        final cards = [
          DailyTouchCard(
            title: "آية اليوم",
            icon: Icons.menu_book_outlined,
            text: ayah?.verse?.arabic ?? "إِنَّ مَعَ ٱلْعُسْرِ يُسْرًا",
            subtitle:
                "سورة ${ayah?.surah?.nameArabic ?? 'الشرح'} · الآية ${toArabicDigits((ayah?.verse?.ayah ?? 6).toString())}",
            actionLabel: "تفسير",
            onActionTap: () async {
              if (ayah?.surah?.number == null || ayah?.verse?.ayah == null) {
                return;
              }
              await showAyahDetailsSheet(
                context,
                surah: ayah!.surah!.number!,
                ayah: ayah.verse!.ayah!,
                surahName: ayah.surah?.nameArabic ?? "",
                ayahText: ayah.verse?.arabic ?? "",
              );
              // ممكن يكون علّمها للتدبر من جوّه الشيت
              cubit.refreshAyahBookmark();
            },
            isBookmarked: cubit.isAyahBookmarked,
            // العلامة بتروح "تدبراتي" بالتاجز والملاحظة
            onBookmarkTap: () async {
              if (ayah?.surah?.number == null || ayah?.verse?.ayah == null) {
                return;
              }
              final changed = await showMarkAyahSheet(
                context,
                surah: ayah!.surah!.number!,
                ayah: ayah.verse!.ayah!,
                surahName: ayah.surah?.nameArabic ?? "",
                ayahText: ayah.verse?.arabic ?? "",
              );
              if (changed) cubit.refreshAyahBookmark();
            },
          ),
          DailyTouchCard(
            title: "حديث اليوم",
            icon: Icons.format_quote_rounded,
            text: hadith?.arabic ?? "إنما الأعمال بالنيات",
            textMaxLines: 3,
            subtitle:
                "${hadithCollectionName(hadith?.collection)} · ${toArabicDigits((hadith?.hadithnumber ?? 1).toString())}",
            // الحديث ممكن يبقى طويل: بيتفتح كامل في قارئ الحديث
            actionLabel: "اقرأ كاملًا",
            actionIcon: Icons.open_in_full_rounded,
            onActionTap: hadith == null ? null : () => openHadith(),
            onTextTap: hadith == null ? null : () => openHadith(),
          ),
          DailyTouchCard(
            title: "دعاء اليوم",
            icon: Icons.volunteer_activism_outlined,
            text: dua?.arabic ?? "اللَّهُ أَكْبَرُ",
            textMaxLines: 3,
            subtitle: duaSubtitle,
            actionLabel: "اقرأ كاملًا",
            actionIcon: Icons.open_in_full_rounded,
            onActionTap: dua == null ? null : () => openDua(),
            onTextTap: dua == null ? null : () => openDua(),
          ),
          DailyTouchCard(
            title: "من أسماء الله الحسنى",
            icon: Icons.auto_awesome_outlined,
            text: allahName?.arabic ?? "المَجِيدُ",
            // المعنى بالعربي لو موجود، وإلا ترتيب الاسم
            subtitle:
                allahNameMeaning ??
                "الاسم ${toArabicDigits((allahName?.number ?? 1).toString())} من ٩٩",
            actionLabel: "المعنى والأثر",
            actionIcon: Icons.lightbulb_outline_rounded,
            onActionTap: allahName == null
                ? null
                : () => showAllahNameDetailsSheet(context, allahName),
            onTextTap: allahName == null
                ? null
                : () => showAllahNameDetailsSheet(context, allahName),
          ),
          if (whyOfDay != null)
            DailyTouchCard(
              title: "سؤال اليوم",
              icon: Icons.help_outline_rounded,
              text: whyOfDay.title,
              subtitle: "من سلسلة «ليه؟»",
              actionLabel: "اعرف الإجابة",
              actionIcon: Icons.arrow_back_rounded,
              onActionTap: openWhy,
              onTextTap: openWhy,
            ),
        ];

        return Column(
          children: [
            SizedBox(
              height: 175.h,
              child: AppSkeleton(
                enabled: isLoading,
                child: PageView.builder(
                  controller: pageController,
                  itemCount: cards.length,
                  itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: cards[index],
                  ),
                ),
              ),
            ),
            Gap(12.h),
            SmoothPageIndicator(
              controller: pageController,
              count: cards.length,
              textDirection: TextDirection.rtl,
              effect: ExpandingDotsEffect(
                dotHeight: 6.h,
                dotWidth: 6.h,
                expansionFactor: 3,
                spacing: 6.w,
                activeDotColor: context.colors.gold,
                dotColor: context.colors.border,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        children: [
          Text(
            "حصلت مشكلة في التحميل",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 13.sp,
              color: context.colors.muted,
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(
              "إعادة المحاولة",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontWeight: FontWeight.bold,
                color: context.colors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
