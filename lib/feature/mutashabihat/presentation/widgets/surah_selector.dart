import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// بدل خانة البحث اللي في التصميم: الـ API مفيهاش بحث في المتشابهات، فبنختار السورة
class SurahSelector extends StatelessWidget {
  const SurahSelector({
    super.key,
    required this.surahs,
    required this.selectedSurah,
    required this.onChanged,
  });
  final List<SurahInfo> surahs;
  final int selectedSurah;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: context.colors.gold),
          Gap(8.w),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: surahs.any((s) => s.number == selectedSurah)
                    ? selectedSurah
                    : null,
                isExpanded: true,
                menuMaxHeight: 400.h,
                hint: Text(
                  "اختر السورة...",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    color: context.colors.muted,
                  ),
                ),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: context.colors.muted,
                ),
                items: surahs
                    .map(
                      (surah) => DropdownMenuItem(
                        value: surah.number,
                        child: Text(
                          "${toArabicDigits(surah.number.toString())}. سورة ${surah.nameArabic ?? ''}",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: context.colors.text,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (number) {
                  if (number != null) onChanged(number);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
