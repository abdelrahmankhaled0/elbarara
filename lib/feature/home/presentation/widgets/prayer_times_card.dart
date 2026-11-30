import 'dart:async';

import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_data.dart';
import 'package:elbarara/feature/home/presentation/widgets/format_prayer_time.dart';
import 'package:elbarara/feature/home/presentation/widgets/prayer_time_chip.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PrayerTimesCard extends StatefulWidget {
  const PrayerTimesCard({super.key, required this.data});

  // لو null يبقى لسه بيحمّل فبنعرض Skeleton
  final PrayerTimesData? data;

  @override
  State<PrayerTimesCard> createState() => _PrayerTimesCardState();
}

class _PrayerTimesCardState extends State<PrayerTimesCard> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    // بنعمل rebuild كل ثانية عشان العداد التنازلي يتحرك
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
    final times = widget.data?.prayerTimes;
    final datetimes = widget.data?.prayerDatetimes;

    // الصلوات الخمس بالترتيب (الشروق مش صلاة فمش بنعدّ عليه)
    final prayers = <({String key, String name, DateTime? at})>[
      (key: "fajr", name: "الفجر", at: datetimes?.fajr),
      (key: "dhuhr", name: "الظهر", at: datetimes?.dhuhr),
      (key: "asr", name: "العصر", at: datetimes?.asr),
      (key: "maghrib", name: "المغرب", at: datetimes?.maghrib),
      (key: "isha", name: "العشاء", at: datetimes?.isha),
    ];

    // نحدد الصلاة الجاية واللي قبلها عشان العداد والـ progress bar
    final now = DateTime.now();
    var nextIndex = prayers.indexWhere(
      (p) => p.at != null && p.at!.isAfter(now),
    );
    DateTime? nextAt;
    DateTime? previousAt;
    if (nextIndex == -1) {
      // عدّى العشاء: الجاية فجر بكرة
      nextIndex = 0;
      nextAt = prayers.first.at?.add(const Duration(days: 1));
      previousAt = prayers.last.at;
    } else {
      nextAt = prayers[nextIndex].at;
      previousAt = nextIndex == 0
          ? prayers.last.at?.subtract(const Duration(days: 1))
          : prayers[nextIndex - 1].at;
    }
    final next = prayers[nextIndex];

    final remaining = nextAt?.difference(now) ?? Duration.zero;
    double progress = 0;
    if (nextAt != null && previousAt != null) {
      final total = nextAt.difference(previousAt).inSeconds;
      final passed = now.difference(previousAt).inSeconds;
      progress = total == 0 ? 0 : (passed / total).clamp(0.0, 1.0);
    }

    final chips = [
      (key: "fajr", name: "الفجر", time: times?.fajr),
      (key: "sunrise", name: "الشروق", time: times?.sunrise),
      (key: "dhuhr", name: "الظهر", time: times?.dhuhr),
      (key: "asr", name: "العصر", time: times?.asr),
      (key: "maghrib", name: "المغرب", time: times?.maghrib),
      (key: "isha", name: "العشاء", time: times?.isha),
    ];

    return Skeletonizer(
      enabled: widget.data == null,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16.sp,
                        color: AppColors.goldColorLight,
                      ),
                      Gap(4.w),
                      Text(
                        AppConstants.cityName,
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.lightColorLight,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.shadowColorLight,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          AppConstants.prayerMethodName,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColorLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(8.h),
                  Text(
                    "صلاة ${next.name} بعد",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      color: AppColors.lightColorLight,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        formatCountdown(remaining),
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 34.sp,
                          height: 1.3,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryColorLight,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        formatPrayerTime(
                          chips.firstWhere((c) => c.key == next.key).time,
                        ),
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.goldColorLight,
                        ),
                      ),
                    ],
                  ),
                  Gap(6.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5.h,
                      color: AppColors.goldColorLight,
                      backgroundColor: AppColors.borderColorLight,
                    ),
                  ),
                ],
              ),
            ),
            Gap(14.h),
            SizedBox(
              height: 52.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: chips.length,
                separatorBuilder: (context, index) => Gap(8.w),
                itemBuilder: (context, index) {
                  final chip = chips[index];
                  return PrayerTimeChip(
                    name: chip.name,
                    time: formatPrayerTime(chip.time),
                    isNext: widget.data != null && chip.key == next.key,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
