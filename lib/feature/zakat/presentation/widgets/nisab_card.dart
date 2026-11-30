import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_data.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/format_money.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NisabCard extends StatelessWidget {
  const NisabCard({super.key, required this.prices, this.aboveNisab});
  final ZakatPricesData? prices;
  // null = لسه محسبناش
  final bool? aboveNisab;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: prices == null,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "النصاب الحالي (${toArabicDigits((prices?.nisabGoldGrams ?? 85).toString())} غ ذهب)",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lightColorLight,
                    ),
                  ),
                  Text(
                    formatMoney(prices?.nisabGoldValue ?? 551275),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColorLight,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (aboveNisab != null)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: aboveNisab!
                          ? AppColors.shadowColorLight
                          : AppColors.goldColorLight.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Text(
                      aboveNisab! ? "أنت فوق النصاب" : "أقل من النصاب",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: aboveNisab!
                            ? AppColors.primaryColorLight
                            : AppColors.goldColorLight,
                      ),
                    ),
                  ),
                Text(
                  "نصاب الفضة: ${formatMoney(prices?.nisabSilverValue ?? 46368)}",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 10.sp,
                    color: AppColors.lightColorLight,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
