import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/format_money.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_gradient_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ZakatResultCard extends StatelessWidget {
  const ZakatResultCard({
    super.key,
    required this.title,
    required this.amount,
    required this.subtitle,
  });
  final String title;
  final double? amount;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ZakatGradientCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: context.colors.onCard,
            ),
          ),
          Text(
            formatMoney(amount),
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 30.sp,
              fontWeight: FontWeight.w800,
              color: context.colors.gold,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 11.sp,
              color: context.colors.onCard,
            ),
          ),
        ],
      ),
    );
  }
}
