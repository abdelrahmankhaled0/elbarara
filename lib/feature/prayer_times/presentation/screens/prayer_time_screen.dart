import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/monthly_tab.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/prayer_times_header.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/ramadan_tab.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/today_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PrayerTimeScreen extends StatelessWidget {
  const new({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: TextStyle(fontFamily: AppFonts.cairoFont),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = PrayerTimesCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<PrayerTimesCubit, PrayerTimesStates>(
          listener: (context, state) {
            if (state is PrayerTimesUpdateLocationErrorState) {
              _showMessage(context, state.error);
            } else if (state is PrayerTimesUpdateLocationSuccessState) {
              _showMessage(context, "تم تحديث الموقع: ${cubit.cityName}");
            }
          },
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: cubit.reloadAll,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(16.r),
                child: Column(
                  children: [
                    PrayerTimesHeader(
                      cityName: cubit.cityName,
                      isUpdatingLocation:
                          state is PrayerTimesUpdateLocationLoadingState,
                      onUpdateLocation: cubit.updateLocation,
                    ),
                    Gap(16.h),
                    SegmentedTabs(
                      tabs: const ["اليوم", "الشهري", "رمضان"],
                      currentIndex: cubit.currentTab,
                      onChanged: cubit.changeTab,
                    ),
                    Gap(16.h),
                    switch (cubit.currentTab) {
                      0 when state is PrayerTimesGetTodayErrorState =>
                        ErrorRetryWidget(onRetry: cubit.getToday),
                      0 => const TodayTab(),
                      1 => MonthlyTab(state: state),
                      _ => RamadanTab(state: state),
                    },
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
