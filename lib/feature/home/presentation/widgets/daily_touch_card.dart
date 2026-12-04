import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// كارت واحد من "لمسات اليوم" (آية / حديث / دعاء / اسم من أسماء الله)
class DailyTouchCard extends StatelessWidget {
  const DailyTouchCard({
    super.key,
    required this.title,
    required this.icon,
    required this.text,
    required this.subtitle,
    this.textMaxLines = 2,
    this.actionLabel,
    this.actionIcon = Icons.menu_book_outlined,
    this.onActionTap,
    this.onTextTap,
    this.onBookmarkTap,
    this.isBookmarked = false,
  });

  final String title;
  final IconData icon;
  final String text;
  final String subtitle;
  final int textMaxLines;

  // زرار اختياري تحت على اليمين (زي "تفسير")
  final String? actionLabel;
  final IconData actionIcon;
  final VoidCallback? onActionTap;
  // الضغط على النص نفسه (زي فتح الحديث كامل)
  final VoidCallback? onTextTap;
  final VoidCallback? onBookmarkTap;
  final bool isBookmarked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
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
              Container(
                padding: EdgeInsets.all(5.r),
                decoration: BoxDecoration(
                  color: context.colors.gold.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 14.sp, color: context.colors.gold),
              ),
              Gap(8.w),
              Text(
                title,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.text,
                ),
              ),
            ],
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTextTap,
              child: Center(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  maxLines: textMaxLines,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppFonts.amiriFont,
                    fontSize: textMaxLines > 2 ? 15.sp : 22.sp,
                    height: 1.8,
                    color: context.colors.text,
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 11.sp,
                color: context.colors.muted,
              ),
            ),
          ),
          Divider(color: context.colors.border, height: 12.h),
          Row(
            children: [
              if (actionLabel != null)
                InkWell(
                  onTap: onActionTap,
                  child: Row(
                    children: [
                      Icon(
                        actionIcon,
                        size: 14.sp,
                        color: context.colors.primary,
                      ),
                      Gap(4.w),
                      Text(
                        actionLabel!,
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
              const Spacer(),
              if (onBookmarkTap != null)
                InkWell(
                  onTap: onBookmarkTap,
                  child: Padding(
                    padding: EdgeInsets.all(4.r),
                    child: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      size: 16.sp,
                      color: isBookmarked
                          ? context.colors.gold
                          : context.colors.muted,
                    ),
                  ),
                ),
              Gap(8.w),
              InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: "$text\n$subtitle"));
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          "تم النسخ",
                          style: TextStyle(fontFamily: AppFonts.cairoFont),
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                },
                child: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: Icon(
                    Icons.copy_rounded,
                    size: 16.sp,
                    color: context.colors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
