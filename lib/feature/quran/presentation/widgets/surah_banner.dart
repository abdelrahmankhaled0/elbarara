import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// عنوان السورة الأخضر + البسملة
class SurahBanner extends StatelessWidget {
  const SurahBanner({
    super.key,
    required this.name,
    required this.showBismillah,
  });
  final String name;
  final bool showBismillah;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 6.h),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
            ),
            image: AppTheme.greenCardPattern,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: context.colors.gold, width: 1.5),
          ),
          child: Text(
            "سورة $name",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppFonts.amiriFont,
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: context.colors.onCard,
            ),
          ),
        ),
        if (showBismillah) ...[
          Gap(8.h),
          Text(
            "بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ",
            style: TextStyle(
              fontFamily: AppFonts.amiriFont,
              fontSize: 20.sp,
              color: context.colors.text,
            ),
          ),
        ],
        Gap(8.h),
      ],
    );
  }
}
