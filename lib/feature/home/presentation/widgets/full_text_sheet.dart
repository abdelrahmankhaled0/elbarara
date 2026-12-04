import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// شيت بيعرض نص طويل كامل بسكرول (زي دعاء اليوم) مع زرار نسخ
Future<void> showFullTextSheet(
  BuildContext context, {
  required String title,
  required String text,
  String subtitle = "",
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.bg,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) => SingleChildScrollView(
        controller: scrollController,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
        child: Column(
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.colors.border,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Gap(12.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(
                        text: subtitle.isEmpty ? text : "$text\n$subtitle",
                      ),
                    );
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
                  icon: Icon(Icons.copy_rounded, color: context.colors.muted),
                ),
              ],
            ),
            Gap(8.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: context.colors.card,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: context.colors.border),
              ),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 20.sp,
                  height: 2,
                  color: context.colors.text,
                ),
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              Gap(10.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  color: context.colors.muted,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
