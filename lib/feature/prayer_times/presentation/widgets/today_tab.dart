import 'package:elbarara/core/widgets/app_skeleton.dart';

import 'dart:async';

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/feature/home/presentation/widgets/format_prayer_time.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/calculation_method_card.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/calculation_methods_sheet.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/next_prayer_card.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/prayer_time_row.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TodayTab extends StatefulWidget {
  const TodayTab({super.key});

  @override
  State<TodayTab> createState() => _TodayTabState();
}

class _TodayTabState extends State<TodayTab> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    // rebuild كل ثانية عشان العداد والصلاة "التالية" يتحدّثوا
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = PrayerTimesCubit.get(context);
    final today = cubit.today;
    final times = today?.prayerTimes;
    final next = getNextPrayer(today?.prayerDatetimes);

    final rows = [
      (
        key: "fajr",
        name: "الفجر",
        time: times?.fajr,
        icon: Icons.nightlight_round,
      ),
      (
        key: "sunrise",
        name: "الشروق",
        time: times?.sunrise,
        icon: Icons.wb_twilight_rounded,
      ),
      (
        key: "dhuhr",
        name: "الظهر",
        time: times?.dhuhr,
        icon: Icons.wb_sunny_outlined,
      ),
      (
        key: "asr",
        name: "العصر",
        time: times?.asr,
        icon: Icons.wb_sunny_outlined,
      ),
      (
        key: "maghrib",
        name: "المغرب",
        time: times?.maghrib,
        icon: Icons.nightlight_round,
      ),
      (
        key: "isha",
        name: "العشاء",
        time: times?.isha,
        icon: Icons.nightlight_round,
      ),
    ];

    return AppSkeleton(
      enabled: today == null,
      child: Column(
        children: [
          NextPrayerCard(
            next: next,
            time: rows.firstWhere((row) => row.key == next.key).time,
          ),
          Gap(12.h),
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.colors.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  if (i != 0)
                    Divider(
                      height: 1,
                      indent: 12.w,
                      endIndent: 12.w,
                      color: context.colors.border,
                    ),
                  PrayerTimeRow(
                    name: rows[i].name,
                    time: formatPrayerTime(rows[i].time),
                    icon: rows[i].icon,
                    isNext: today != null && rows[i].key == next.key,
                  ),
                ],
              ],
            ),
          ),
          Gap(12.h),
          CalculationMethodCard(
            methodName: cubit.prayerMethodName,
            onTap: () => showCalculationMethodsSheet(context),
          ),
        ],
      ),
    );
  }
}
