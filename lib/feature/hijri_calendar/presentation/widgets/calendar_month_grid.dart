import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CalendarMonthGrid extends StatelessWidget {
  const CalendarMonthGrid({
    super.key,
    required this.monthStart,
    required this.daysInMonth,
    required this.today,
    required this.eventDays,
  });
  final DateTime monthStart;
  final int daysInMonth;
  // رقم يوم النهارده لو الشهر المعروض هو الشهر الحالي
  final int? today;
  final Set<int> eventDays;

  static const weekDays = [
    "السبت",
    "الأحد",
    "الاثنين",
    "الثلاثاء",
    "الأربعاء",
    "الخميس",
    "الجمعة",
  ];

  @override
  Widget build(BuildContext context) {
    // الأسبوع بيبدأ السبت: weekday في Dart (الاثنين = ١ ... الأحد = ٧)
    final leadingEmpty = (monthStart.weekday + 1) % 7;
    return Column(
      children: [
        Row(
          children: [
            for (final day in weekDays)
              Expanded(
                child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 10.sp,
                    color: AppColors.lightColorLight,
                  ),
                ),
              ),
          ],
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: leadingEmpty + daysInMonth,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisExtent: 44.h,
          ),
          itemBuilder: (context, index) {
            if (index < leadingEmpty) return const SizedBox.shrink();
            final day = index - leadingEmpty + 1;
            final isToday = day == today;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 34.r,
                  height: 34.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isToday
                        ? AppColors.primaryColorLight
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    toArabicDigits(day.toString()),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: isToday
                          ? AppColors.textOnCard
                          : AppColors.textColorLight,
                    ),
                  ),
                ),
                // نقطة دهبي تحت أيام المناسبات
                Container(
                  width: 5.r,
                  height: 5.r,
                  decoration: BoxDecoration(
                    color: eventDays.contains(day)
                        ? AppColors.goldColorLight
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
