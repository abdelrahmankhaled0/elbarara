import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/quran/data/models/reciters/response/reciters_response/reciter.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ReciterCard extends StatelessWidget {
  const ReciterCard({
    super.key,
    required this.reciter,
    required this.isSelected,
    required this.onTap,
  });
  final Reciter reciter;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final name = reciter.nameArabic ?? reciter.name ?? "";
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.tint : context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? context.colors.gold : context.colors.border,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colors.gold.withValues(alpha: 0.12),
                border: Border.all(color: context.colors.gold),
              ),
              child: Text(
                name.isEmpty ? "" : name.characters.first,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 18.sp,
                  color: context.colors.gold,
                ),
              ),
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Text(
                    reciter.style == "Mujawwad" ? "مجوّد" : "مرتّل",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: context.colors.gold),
          ],
        ),
      ),
    );
  }
}
