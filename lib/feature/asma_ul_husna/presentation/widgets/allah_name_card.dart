import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_meanings_repo.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AllahNameCard extends StatelessWidget {
  const AllahNameCard({super.key, required this.name, required this.onTap});
  final AllahName name;
  final VoidCallback onTap;

  String? get _shortMeaning => Injection.getIt<AsmaMeaningsRepo>()
      .meaningOf(number: name.number, arabic: name.arabic)
      ?.meaning
      .split(RegExp('[،,.]'))
      .first;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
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
                  color: context.colors.gold.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  toArabicDigits((name.number ?? 0).toString()),
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 9.sp,
                    color: context.colors.gold,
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
                      color: context.colors.gold,
                    ),
                  ),
                ),
              ),
            ),
            // المعنى بالعربي (أول جملة) ولو مش موجود الإنجليزي
            Text(
              _shortMeaning ?? name.english ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              textDirection: _shortMeaning == null ? TextDirection.ltr : null,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 11.sp,
                color: context.colors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
