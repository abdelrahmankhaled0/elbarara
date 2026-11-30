import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_data.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/format_money.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MoreZakatCard extends StatelessWidget {
  const MoreZakatCard({super.key, required this.prices, required this.onTap});
  final ZakatPricesData? prices;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
          begin: AlignmentGeometry.topRight,
          end: AlignmentGeometry.bottomLeft,
        ),
        image: AppTheme.greenCardPattern,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calculate_outlined,
            size: 30.sp,
            color: context.colors.gold,
          ),
          Gap(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "حاسبة الزكاة",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.onCard,
                  ),
                ),
                Text(
                  prices == null
                      ? "زكاة المال وزكاة الزروع"
                      : "الذهب ${formatMoney(prices!.goldPricePerGram)} · الفضة ${formatMoney(prices!.silverPricePerGram)} للجرام",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 11.sp,
                    color: context.colors.onCard.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: context.colors.gold,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Text(
                "احسب الآن",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
