import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/azkar/data/models/all_duas/response/all_duas_response/dua_category.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/azkar_names.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });
  final List<DuaCategory> categories;
  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = <({String? id, String name, IconData icon})>[
      (id: null, name: "الكل", icon: Icons.grid_view_rounded),
      for (final category in categories)
        (
          id: category.id,
          name: duaCategoryName(category.id),
          icon: duaCategoryIcon(category.id),
        ),
    ];
    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: items.length,
        separatorBuilder: (context, index) => Gap(8.w),
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = item.id == selected;
          return GestureDetector(
            onTap: () => onSelected(item.id),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.primary
                    : context.colors.card,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(
                  color: isSelected
                      ? context.colors.primary
                      : context.colors.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    size: 16.sp,
                    color: isSelected
                        ? context.colors.onCard
                        : context.colors.gold,
                  ),
                  Gap(6.w),
                  Text(
                    item.name,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: isSelected
                          ? context.colors.onCard
                          : context.colors.text,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
