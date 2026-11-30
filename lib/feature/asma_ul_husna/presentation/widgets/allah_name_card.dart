import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AllahNameCard extends StatelessWidget {
  const AllahNameCard({super.key, required this.name, required this.onTap});
  final AllahName name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topStart,
              child: Container(
                width: 22.r,
                height: 22.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.goldColorLight.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  toArabicDigits((name.number ?? 0).toString()),
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 9.sp,
                    color: AppColors.goldColorLight,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: FittedBox(
                  child: Text(
                    name.arabic ?? "",
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.goldColorLight,
                    ),
                  ),
                ),
              ),
            ),
            Text(
              name.english ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 11.sp,
                color: AppColors.lightColorLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
