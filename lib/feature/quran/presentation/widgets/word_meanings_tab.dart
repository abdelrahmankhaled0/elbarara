import 'package:elbarara/core/widgets/app_skeleton.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/quran/data/models/ayah_words/response/ayah_words_response/word.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// ملحوظة: الـ API بترجع النطق والمعنى بالإنجليزي بس (مفيهاش الجذر ولا الصرف)
class WordMeaningsTab extends StatelessWidget {
  const WordMeaningsTab({super.key, required this.state});
  final AyahDetailsStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AyahDetailsCubit.get(context);
    if (state is AyahDetailsGetWordsErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getWords);
    }
    // الـ API بترجع رقم الآية كـ "كلمة" من نوع end فبنشيلها
    final words = (cubit.words ?? [])
        .where((word) => word.type == "word")
        .toList();
    final isLoading = cubit.words == null;
    final selectedIndex = cubit.selectedWordIndex.clamp(
      0,
      words.isEmpty ? 0 : words.length - 1,
    );
    final selected = words.isEmpty ? null : words[selectedIndex];

    return AppSkeleton(
      enabled: isLoading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "اضغط على الكلمة لمعرفة نطقها ومعناها",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 11.sp,
              color: context.colors.muted,
            ),
          ),
          Gap(8.h),
          SizedBox(
            height: 46.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: isLoading ? 4 : words.length,
              separatorBuilder: (context, index) => Gap(8.w),
              itemBuilder: (context, index) {
                final isSelected = !isLoading && index == selectedIndex;
                return GestureDetector(
                  onTap: () => cubit.selectWord(index),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.colors.primary
                          : context.colors.tint,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Text(
                      isLoading ? "ٱلْحَمْدُ" : words[index].arabic ?? "",
                      style: TextStyle(
                        fontFamily: AppFonts.amiriFont,
                        fontSize: 18.sp,
                        color: isSelected
                            ? context.colors.onCard
                            : context.colors.text,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Gap(12.h),
          _WordDetailsCard(word: selected),
        ],
      ),
    );
  }
}

class _WordDetailsCard extends StatelessWidget {
  const _WordDetailsCard({required this.word});
  final Word? word;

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
            word?.arabic ?? "رَبِّ",
            style: TextStyle(
              fontFamily: AppFonts.amiriFont,
              fontSize: 40.sp,
              color: context.colors.gold,
            ),
          ),
          Divider(color: context.colors.border),
          _row(context, "النطق", word?.transliteration?.text ?? "rabbi"),
          _row(context, "المعنى", word?.translation ?? "the Lord"),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          SizedBox(
            width: 70.w,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 12.sp,
                color: context.colors.muted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.colors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
