import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/home/presentation/widgets/format_prayer_time.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/prayer_times/data/models/ramadan/response/ramadan_response/ramadan_day.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class RamadanTab extends StatelessWidget {
  const RamadanTab({super.key, required this.state});
  final PrayerTimesStates state;

  String _formatDate(String? date) {
    final parsed = DateTime.tryParse(date ?? "");
    if (parsed == null) return "";
    return toArabicDigits(DateFormat('d MMMM', 'ar').format(parsed));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = PrayerTimesCubit.get(context);
    if (state is PrayerTimesGetRamadanErrorState) {
      return Padding(
        padding: EdgeInsets.only(top: 24.h),
        child: ErrorRetryWidget(onRetry: cubit.getRamadan),
      );
    }
    final ramadan = cubit.ramadan;
    if (ramadan == null) {
      return Padding(
        padding: EdgeInsets.only(top: 40.h),
        child: CircularProgressIndicator(color: AppColors.primaryColorLight),
      );
    }

    final todayString = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
              begin: AlignmentGeometry.topRight,
              end: AlignmentGeometry.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "رمضان ${toArabicDigits((ramadan.hijriYear ?? 0).toString())} هـ",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.goldColorLight,
                ),
              ),
              Text(
                "من ${_formatDate(ramadan.ramadanStart)} إلى ${_formatDate(ramadan.ramadanEnd)} · ${toArabicDigits((ramadan.ramadanDays ?? 0).toString())} يومًا",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  color: AppColors.textOnCard,
                ),
              ),
            ],
          ),
        ),
        Gap(12.h),
        Row(
          children: [
            _headerCell("اليوم", flex: 2),
            _headerCell("السحور"),
            _headerCell("الإفطار"),
          ],
        ),
        Gap(6.h),
        for (final day in ramadan.days ?? <RamadanDay>[])
          _RamadanDayRow(
            day: day,
            date: _formatDate(day.date),
            isToday: day.date == todayString,
          ),
      ],
    );
  }

  Widget _headerCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.lightColorLight,
        ),
      ),
    );
  }
}

class _RamadanDayRow extends StatelessWidget {
  const _RamadanDayRow({
    required this.day,
    required this.date,
    required this.isToday,
  });
  final RamadanDay day;
  final String date;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 6.h),
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: isToday ? AppColors.shadowColorLight : AppColors.cardColorLight,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isToday
              ? AppColors.primaryColorLight
              : AppColors.borderColorLight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 28.r,
                  height: 28.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.goldColorLight.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    toArabicDigits((day.day ?? 0).toString()),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.goldColorLight,
                    ),
                  ),
                ),
                Gap(8.w),
                Text(
                  date,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    color: AppColors.textColorLight,
                  ),
                ),
              ],
            ),
          ),
          _timeCell(formatPrayerTime(day.fajr)),
          _timeCell(formatPrayerTime(day.maghrib)),
        ],
      ),
    );
  }

  Widget _timeCell(String time) {
    return Expanded(
      child: Text(
        time,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColorLight,
        ),
      ),
    );
  }
}
