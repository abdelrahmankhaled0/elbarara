import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuranIndexHeader extends StatelessWidget {
  const QuranIndexHeader({
    super.key,
    this.onContinueReading,
    this.readingMarkLabel,
    this.onOpenReadingMark,
    this.onOpenTadabbur,
  });
  // null = مفيش قراءة سابقة فمش بنظهر الزرار
  final VoidCallback? onContinueReading;
  // "سورة البقرة · الآية ٢٥" لو فيه علامة "وقفت هنا"
  final String? readingMarkLabel;
  final VoidCallback? onOpenReadingMark;
  final VoidCallback? onOpenTadabbur;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "القرآن الكريم",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                      height: 1.4,
                    ),
                  ),
                  Text(
                    "١١٤ سورة · ٣٠ جزءًا · ٦٢٣٦ آية",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            if (onOpenTadabbur != null)
              _Pill(
                icon: Icons.bookmarks_outlined,
                label: "تدبراتي",
                onTap: onOpenTadabbur!,
              ),
            if (onContinueReading != null) ...[
              Gap(6.w),
              _Pill(
                icon: Icons.history_rounded,
                label: "متابعة القراءة",
                onTap: onContinueReading!,
              ),
            ],
          ],
        ),
        if (readingMarkLabel != null && onOpenReadingMark != null) ...[
          Gap(10.h),
          InkWell(
            onTap: onOpenReadingMark,
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: context.colors.gold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: context.colors.gold),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.where_to_vote_rounded,
                    size: 20.sp,
                    color: context.colors.gold,
                  ),
                  Gap(8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "علامة القراءة",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            color: context.colors.muted,
                          ),
                        ),
                        Text(
                          readingMarkLabel!,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w800,
                            color: context.colors.text,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "أكمل من هنا",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.primary,
                    ),
                  ),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: context.colors.primary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: context.colors.tint,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16.sp, color: context.colors.gold),
            Gap(4.w),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: context.colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
