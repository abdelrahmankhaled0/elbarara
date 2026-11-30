import 'package:elbarara/core/widgets/app_skeleton.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TafsirTab extends StatelessWidget {
  const TafsirTab({super.key, required this.state});
  final AyahDetailsStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AyahDetailsCubit.get(context);
    final isLoading = state is AyahDetailsGetTafsirLoadingState;
    final sourceName =
        AyahDetailsCubit.tafsirSources[cubit.selectedTafsirKey] ?? "";

    return Column(
      children: [
        // اختيار مصدر التفسير
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: context.colors.card,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: context.colors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: cubit.selectedTafsirKey,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: context.colors.gold,
              ),
              items: AyahDetailsCubit.tafsirSources.entries
                  .map(
                    (source) => DropdownMenuItem(
                      value: source.key,
                      child: Text(
                        source.value,
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: context.colors.text,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (key) {
                if (key != null && key != cubit.selectedTafsirKey) {
                  cubit.getTafsir(key);
                }
              },
            ),
          ),
        ),
        Gap(12.h),
        if (state is AyahDetailsGetTafsirErrorState)
          ErrorRetryWidget(onRetry: cubit.getTafsir)
        else
          AppSkeleton(
            enabled: isLoading || cubit.tafsir == null,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: context.colors.card,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: context.colors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.menu_book_outlined,
                        size: 16.sp,
                        color: context.colors.gold,
                      ),
                      Gap(6.w),
                      Text(
                        sourceName,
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
                    cubit.tafsir?.text ?? "الثناء الكامل والشكر لله وحده؛ فهو خالق المخلوقات كلها ومالكها ومربّيها ومدبّر شؤونها.",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 14.sp,
                      height: 2,
                      color: context.colors.text,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
