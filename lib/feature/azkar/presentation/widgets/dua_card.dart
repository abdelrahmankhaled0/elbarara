import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/azkar_names.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/dua_counter_ring.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/dua.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class DuaCard extends StatelessWidget {
  const DuaCard({
    super.key,
    required this.dua,
    required this.count,
    required this.onCount,
    required this.onReset,
  });
  final Dua dua;
  final int count;
  final VoidCallback onCount;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.gold.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    duaCategoryName(dua.category),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                      color: context.colors.gold,
                    ),
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: dua.arabic ?? ""));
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
                      size: 18.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ),
              ],
            ),
            Gap(10.h),
            Text(
              dua.arabic ?? "",
              style: TextStyle(
                fontFamily: AppFonts.amiriFont,
                fontSize: 20.sp,
                height: 2,
                color: context.colors.text,
              ),
            ),
            if (dua.translation != null) ...[
              Gap(8.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: context.colors.tint,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Text(
                  dua.translation!,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    height: 1.6,
                    color: context.colors.muted,
                  ),
                ),
              ),
            ],
            Gap(10.h),
            Row(
              children: [
                Icon(
                  Icons.menu_book_outlined,
                  size: 14.sp,
                  color: context.colors.gold,
                ),
                Gap(4.w),
                Expanded(
                  child: Text(
                    dua.reference ?? dua.source ?? "",
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                      color: context.colors.muted,
                    ),
                  ),
                ),
                Gap(8.w),
                DuaCounterRing(
                  count: count,
                  target: dua.repeat ?? 1,
                  onTap: onCount,
                  onReset: onReset,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
