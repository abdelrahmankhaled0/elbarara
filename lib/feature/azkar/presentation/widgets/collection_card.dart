import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_collections/response/hadith_collections_response/hadith_collection.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/azkar_names.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CollectionCard extends StatelessWidget {
  const CollectionCard({
    super.key,
    required this.collection,
    required this.isSelected,
    required this.onTap,
  });
  final HadithCollection collection;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = isSelected ? context.colors.onCard : context.colors.text;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160.w,
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [AppTheme.gradientStart, AppTheme.gradientEnd],
                  begin: AlignmentGeometry.topRight,
                  end: AlignmentGeometry.bottomLeft,
                )
              : null,
          image: isSelected ? AppTheme.greenCardPattern : null,
          color: isSelected ? null : context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? context.colors.gold : context.colors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.menu_book_outlined,
                  size: 18.sp,
                  color: context.colors.gold,
                ),
                const Spacer(),
                Text(
                  "${toArabicDigits((collection.totalHadiths ?? 0).toString())} حديث",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              collection.arabicName ?? collection.name ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
            Text(
              hadithAuthorName(collection.key),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 10.sp,
                color: isSelected
                    ? context.colors.onCard.withValues(alpha: 0.8)
                    : context.colors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
