import 'package:elbarara/core/widgets/app_skeleton.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_data.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/format_money.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_gradient_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ZakatPricesCard extends StatelessWidget {
  const ZakatPricesCard({super.key, required this.prices});
  final ZakatPricesData? prices;

  @override
  Widget build(BuildContext context) {
    return AppSkeleton(
      enabled: prices == null,
      child: ZakatGradientCard(
        child: Row(
          children: [
            Expanded(
              child: _PriceItem(
                title: "سعر غرام الذهب",
                value: formatMoney(prices?.goldPricePerGram ?? 6485),
              ),
            ),
            Container(
              width: 1,
              height: 36.h,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            Expanded(
              child: _PriceItem(
                title: "سعر غرام الفضة",
                value: formatMoney(prices?.silverPricePerGram ?? 77),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceItem extends StatelessWidget {
  const _PriceItem({required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 11.sp,
            color: context.colors.onCard,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: context.colors.gold,
          ),
        ),
      ],
    );
  }
}
