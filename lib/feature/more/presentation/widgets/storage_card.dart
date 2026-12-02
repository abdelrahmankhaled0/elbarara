import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// بيفتح صفحة التحميلات والتخزين
class StorageCard extends StatelessWidget {
  const StorageCard({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: context.colors.tint,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.download_for_offline_outlined,
                color: context.colors.primary,
              ),
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "التحميلات والتخزين",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Text(
                    "السور المتحمّلة والبيانات المحفوظة من غير نت",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_left_rounded, color: context.colors.muted),
          ],
        ),
      ),
    );
  }
}
