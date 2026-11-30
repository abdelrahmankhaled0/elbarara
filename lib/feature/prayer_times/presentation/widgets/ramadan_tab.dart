import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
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
        child: CircularProgressIndicator(color: context.colors.primary),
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
            image: AppTheme.greenCardPattern,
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
                  color: context.colors.gold,
                ),
              ),
              Text(
                "من ${_formatDate(ramadan.ramadanStart)} إلى ${_formatDate(ramadan.ramadanEnd)} · ${toArabicDigits((ramadan.ramadanDays ?? 0).toString())} يومًا",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  color: context.colors.onCard,
                ),
              ),
            ],
          ),
        ),
        Gap(12.h),
        Row(
          children: [
            _headerCell(context, "اليوم", flex: 2),
            _headerCell(context, "السحور"),
            _headerCell(context, "الإفطار"),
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

  Widget _headerCell(BuildContext context, String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          fontWeight: FontWeight.w800,
          color: context.colors.muted,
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
        color: isToday ? context.colors.tint : context.colors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isToday ? context.colors.primary : context.colors.border,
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
                    color: context.colors.gold.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    toArabicDigits((day.day ?? 0).toString()),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.gold,
                    ),
                  ),
                ),
                Gap(8.w),
                Text(
                  date,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    color: context.colors.text,
                  ),
                ),
              ],
            ),
          ),
          _timeCell(context, formatPrayerTime(day.fajr)),
          _timeCell(context, formatPrayerTime(day.maghrib)),
        ],
      ),
    );
  }

  Widget _timeCell(BuildContext context, String time) {
    return Expanded(
      child: Text(
        time,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          color: context.colors.primary,
        ),
      ),
    );
  }
}
