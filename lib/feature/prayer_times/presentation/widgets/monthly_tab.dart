import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/home/presentation/widgets/format_prayer_time.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/prayer_day.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MonthlyTab extends StatelessWidget {
  const MonthlyTab({super.key, required this.state});
  final PrayerTimesStates state;

  static const headers = [
    "اليوم",
    "الفجر",
    "الشروق",
    "الظهر",
    "العصر",
    "المغرب",
    "العشاء",
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = PrayerTimesCubit.get(context);
    final now = DateTime.now();
    final isCurrentMonth =
        cubit.selectedMonth.year == now.year &&
        cubit.selectedMonth.month == now.month;

    return Column(
      children: [
        // التنقل بين الشهور
        Container(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          decoration: BoxDecoration(
            color: AppColors.cardColorLight,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColors.borderColorLight),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: cubit.previousMonth,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Text(
                  toArabicDigits(
                    DateFormat('MMMM y', 'ar').format(cubit.selectedMonth),
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textColorLight,
                  ),
                ),
              ),
              IconButton(
                onPressed: cubit.nextMonth,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ),
        Gap(12.h),
        _TableRow(
          cells: headers,
          background: AppColors.primaryColorLight,
          textColor: AppColors.textOnCard,
          bold: true,
        ),
        Gap(4.h),
        if (state is PrayerTimesGetMonthErrorState)
          Padding(
            padding: EdgeInsets.only(top: 24.h),
            child: ErrorRetryWidget(onRetry: cubit.getMonth),
          )
        else if (cubit.monthDays == null)
          Padding(
            padding: EdgeInsets.only(top: 40.h),
            child: CircularProgressIndicator(
              color: AppColors.primaryColorLight,
            ),
          )
        else
          for (final day in cubit.monthDays!)
            _buildDayRow(day, isCurrentMonth && day.day == now.day),
      ],
    );
  }

  Widget _buildDayRow(PrayerDay day, bool isToday) {
    final times = day.prayerTimes;
    return _TableRow(
      cells: [
        toArabicDigits((day.day ?? 0).toString()),
        formatShortTime(times?.fajr),
        formatShortTime(times?.sunrise),
        formatShortTime(times?.dhuhr),
        formatShortTime(times?.asr),
        formatShortTime(times?.maghrib),
        formatShortTime(times?.isha),
      ],
      background: isToday ? AppColors.shadowColorLight : Colors.transparent,
      borderColor: isToday ? AppColors.primaryColorLight : null,
      textColor: AppColors.textColorLight,
      bold: isToday,
    );
  }
}

class _TableRow extends StatelessWidget {
  const _TableRow({
    required this.cells,
    required this.background,
    required this.textColor,
    this.borderColor,
    this.bold = false,
  });
  final List<String> cells;
  final Color background;
  final Color textColor;
  final Color? borderColor;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 4.h),
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14.r),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        children: [
          for (var i = 0; i < cells.length; i++)
            Expanded(
              child: Text(
                cells[i],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  // عمود اليوم أكبر شوية
                  fontSize: i == 0 ? 13.sp : 11.sp,
                  fontWeight: bold || i == 0
                      ? FontWeight.w800
                      : FontWeight.normal,
                  color: textColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
