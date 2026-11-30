import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

// ملحوظة: الـ API بترجع معنى الكلمة بالإنجليزي بس
class WordMeaningsTab extends StatelessWidget {
  const WordMeaningsTab({super.key, required this.state});
  final AyahDetailsStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AyahDetailsCubit.get(context);
    if (state is AyahDetailsGetWordsErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getWords);
    }
    // الآية نفسها بترجع كلمة من نوع "end" (رقم الآية) فبنشيلها
    final words = (cubit.words ?? [])
        .where((word) => word.type == "word")
        .toList();
    final isLoading = cubit.words == null;

    return Skeletonizer(
      enabled: isLoading,
      child: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          for (final word in isLoading ? List.filled(4, null) : words)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.cardColorLight,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: AppColors.borderColorLight),
              ),
              child: Column(
                children: [
                  Text(
                    word?.arabic ?? "ٱلْحَمْدُ",
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontSize: 20.sp,
                      color: AppColors.primaryColorLight,
                    ),
                  ),
                  Gap(2.h),
                  Text(
                    word?.translation ?? "All praises",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: AppColors.lightColorLight,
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
