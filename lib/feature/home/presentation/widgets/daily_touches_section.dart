import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:elbarara/feature/home/presentation/widgets/daily_touch_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/hadith_collection_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/presentation/widgets/ayah_details_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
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

        final cards = [
          DailyTouchCard(
            title: "آية اليوم",
            icon: Icons.menu_book_outlined,
            text: ayah?.verse?.arabic ?? "إِنَّ مَعَ ٱلْعُسْرِ يُسْرًا",
            subtitle:
                "سورة ${ayah?.surah?.nameArabic ?? 'الشرح'} · الآية ${toArabicDigits((ayah?.verse?.ayah ?? 6).toString())}",
            actionLabel: "تفسير",
            onActionTap: () {
              if (ayah?.surah?.number == null || ayah?.verse?.ayah == null) {
                return;
              }
              showAyahDetailsSheet(
                context,
                surah: ayah!.surah!.number!,
                ayah: ayah.verse!.ayah!,
                surahName: ayah.surah?.nameArabic ?? "",
                ayahText: ayah.verse?.arabic ?? "",
              );
            },
            isBookmarked: cubit.isAyahBookmarked,
            onBookmarkTap: () async {
              final messenger = ScaffoldMessenger.of(context);
              await cubit.toggleAyahBookmark();
              messenger
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      cubit.isAyahBookmarked
                          ? "تم حفظ الآية"
                          : "تم إزالة الآية من المحفوظات",
                      style: TextStyle(fontFamily: AppFonts.cairoFont),
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );
            },
          ),
          DailyTouchCard(
            title: "حديث اليوم",
            icon: Icons.format_quote_rounded,
            text: hadith?.arabic ?? "إنما الأعمال بالنيات",
            textMaxLines: 3,
            subtitle:
                "${hadithCollectionName(hadith?.collection)} · ${toArabicDigits((hadith?.hadithnumber ?? 1).toString())}",
          ),
          DailyTouchCard(
            title: "دعاء اليوم",
            icon: Icons.volunteer_activism_outlined,
            text: dua?.arabic ?? "اللَّهُ أَكْبَرُ",
            textMaxLines: 3,
            subtitle: (dua?.repeat ?? 1) > 1
                ? "يُكرر ${toArabicDigits(dua!.repeat.toString())} مرة"
                : "",
          ),
          DailyTouchCard(
            title: "من أسماء الله الحسنى",
            icon: Icons.auto_awesome_outlined,
            text: allahName?.arabic ?? "المَجِيدُ",
            subtitle:
                "الاسم ${toArabicDigits((allahName?.number ?? 1).toString())} من ٩٩",
          ),
        ];

        return Column(
          children: [
            SizedBox(
              height: 175.h,
              child: Skeletonizer(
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
                activeDotColor: AppColors.goldColorLight,
                dotColor: AppColors.borderColorLight,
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
        color: AppColors.cardColorLight,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.borderColorLight),
      ),
      child: Column(
        children: [
          Text(
            "حصلت مشكلة في التحميل",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 13.sp,
              color: AppColors.lightColorLight,
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(
              "إعادة المحاولة",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColorLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
