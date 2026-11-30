import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_cubit.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_states.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/widgets/calendar_month_grid.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/widgets/date_converter_card.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/widgets/hijri_names.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/widgets/upcoming_events_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HijriCalendarScreen extends StatelessWidget {
  const HijriCalendarScreen({super.key});

  // "نوفمبر – ديسمبر ٢٠٢٦" (الشهور الميلادي اللي الشهر الهجري واقع فيها)
  String _gregorianRange(DateTime start, int days) {
    final end = start.add(Duration(days: days - 1));
    final startName = DateFormat('MMMM', 'ar').format(start);
    final endName = DateFormat('MMMM y', 'ar').format(end);
    return toArabicDigits(
      start.month == end.month ? endName : "$startName – $endName",
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = HijriCalendarCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HijriCalendarCubit, HijriCalendarStates>(
          builder: (context, state) {
            final body = switch (state) {
              HijriCalendarErrorState() => ErrorRetryWidget(
                onRetry: cubit.init,
              ),
              HijriCalendarInitialState() ||
              HijriCalendarLoadingState() => Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryColorLight,
                ),
              ),
              _ => _buildContent(context, state),
            };
            return Column(
              children: [
                const AppHeader(
                  title: "التقويم الهجري",
                  subtitle: "الأحداث والأهلة والمحوّل",
                ),
                Expanded(child: body),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, HijriCalendarStates state) {
    final cubit = HijriCalendarCubit.get(context);
    final monthStart = cubit.monthStart;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
      child: Column(
        children: [
          AppCard(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: cubit.previousMonth,
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        "${hijriMonthName(cubit.displayedMonth)} ${toArabicDigits(cubit.displayedYear.toString())} هـ",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textColorLight,
                        ),
                      ),
                      if (monthStart != null)
                        Text(
                          _gregorianRange(monthStart, cubit.daysInMonth),
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            color: AppColors.lightColorLight,
                          ),
                        ),
                    ],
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
          if (state is HijriCalendarMonthLoadingState)
            Padding(
              padding: EdgeInsets.all(40.r),
              child: CircularProgressIndicator(
                color: AppColors.primaryColorLight,
              ),
            )
          else if (state is HijriCalendarMonthErrorState || monthStart == null)
            ErrorRetryWidget(onRetry: cubit.nextMonth)
          else
            CalendarMonthGrid(
              monthStart: monthStart,
              daysInMonth: cubit.daysInMonth,
              today: cubit.isCurrentMonth ? cubit.todayDay : null,
              eventDays: cubit.eventDaysInMonth,
            ),
          Gap(12.h),
          UpcomingEventsCard(
            events: cubit.upcomingEvents,
            crescents: cubit.crescents,
          ),
          Gap(12.h),
          DateConverterCard(state: state),
        ],
      ),
    );
  }
}
