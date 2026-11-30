import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// مكوّن "Segmented Tabs" من الـ Design System
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.tabs,
    required this.currentIndex,
    required this.onChanged,
  });
  final List<String> tabs;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: AppColors.shadowColorLight,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          for (var i = 0; i < tabs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  decoration: BoxDecoration(
                    color: i == currentIndex
                        ? AppColors.primaryColorLight
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[i],
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: i == currentIndex
                          ? AppColors.textOnCard
                          : AppColors.lightColorLight,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
