import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AyahMutashabihatTab extends StatelessWidget {
  const AyahMutashabihatTab({super.key, required this.state});
  final AyahDetailsStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AyahDetailsCubit.get(context);
    if (state is AyahDetailsGetMutashabihatErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getMutashabihat);
    }
    final verses = cubit.similarVerses;
    if (verses != null && verses.isEmpty) {
      return const EmptyMessage(message: "لا توجد آيات متشابهة مع هذه الآية");
    }

    return Skeletonizer(
      enabled: verses == null,
      child: Column(
        children: [
          for (final verse in verses ?? List.filled(2, null))
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                color: AppColors.cardColorLight,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: AppColors.borderColorLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.goldColorLight.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      "${verse?.surahNameArabic ?? 'البقرة'} ${toArabicDigits((verse?.ayah ?? 1).toString())}",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.goldColorLight,
                      ),
                    ),
                  ),
                  Gap(8.h),
                  Text(
                    verse?.arabic ?? "هُدًى وَبُشْرَىٰ لِلْمُؤْمِنِينَ",
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontSize: 18.sp,
                      height: 2,
                      color: AppColors.textColorLight,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
