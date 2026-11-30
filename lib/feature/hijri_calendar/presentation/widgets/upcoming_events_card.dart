import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/islamic_events/response/islamic_events_response/islamic_event.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/moon_phases/response/moon_phases_response/expected_crescent.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/widgets/hijri_names.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/home/presentation/widgets/section_header.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class UpcomingEventsCard extends StatelessWidget {
  const UpcomingEventsCard({
    super.key,
    required this.events,
    required this.crescents,
  });
  final List<({IslamicEvent event, int daysLeft})> events;
  final List<ExpectedCrescent> crescents;

  String _daysLeft(int days) => switch (days) {
    0 => "اليوم",
    1 => "غدًا",
    _ => "بعد ${toArabicDigits(days.toString())} يومًا",
  };

  @override
  Widget build(BuildContext context) {
    final crescentDates = crescents
        .map((c) => DateTime.tryParse(c.date ?? ""))
        .whereType<DateTime>()
        .map((d) => toArabicDigits(DateFormat('d MMMM', 'ar').format(d)))
        .join(" · ");
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: "الأحداث القادمة"),
          Gap(10.h),
          for (final item in events)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: Row(
                children: [
                  Container(
                    width: 8.r,
                    height: 8.r,
                    decoration: BoxDecoration(
                      color: AppColors.goldColorLight,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Gap(8.w),
                  Expanded(
                    child: Text(
                      islamicEventName(item.event.name),
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textColorLight,
                      ),
                    ),
                  ),
                  Text(
                    _daysLeft(item.daysLeft),
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColorLight,
                    ),
                  ),
                ],
              ),
            ),
          if (crescentDates.isNotEmpty) ...[
            Divider(color: AppColors.borderColorLight),
            Row(
              children: [
                Icon(
                  Icons.nightlight_round,
                  size: 16.sp,
                  color: AppColors.goldColorLight,
                ),
                Gap(6.w),
                Text(
                  "الأهلة القادمة: ",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    color: AppColors.lightColorLight,
                  ),
                ),
                Expanded(
                  child: Text(
                    crescentDates,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColorLight,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
