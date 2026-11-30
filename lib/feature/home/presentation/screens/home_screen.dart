import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:elbarara/feature/home/presentation/widgets/daily_touches_section.dart';
import 'package:elbarara/feature/home/presentation/widgets/home_header_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/prayer_times_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/quick_access_section.dart';
import 'package:elbarara/feature/home/presentation/widgets/section_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.get(context);
    return Scaffold(
      body: SafeArea(
        // اسحب لتحت عشان تعمل refresh لكل الداتا
        child: RefreshIndicator(
          onRefresh: () => Future.wait([
            cubit.getHijriDate(),
            cubit.getPrayerTimes(),
            cubit.getDailyTouches(),
          ]),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16.0).r,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeHeaderCard(),
                Gap(12.h),
                BlocBuilder<HomeCubit, HomeStates>(
                  buildWhen: (previous, current) =>
                      current is HomeGetPrayerTimesLoadingState ||
                      current is HomeGetPrayerTimesSuccessState ||
                      current is HomeGetPrayerTimesErrorState,
                  builder: (context, state) {
                    if (state is HomeGetPrayerTimesErrorState) {
                      return Center(
                        child: TextButton(
                          onPressed: cubit.getPrayerTimes,
                          child: const Text("تعذّر تحميل المواقيت، حاول تاني"),
                        ),
                      );
                    }
                    return PrayerTimesCard(
                      cityName: cubit.cityName,
                      methodName: cubit.prayerMethodName,
                      data: state is HomeGetPrayerTimesSuccessState
                          ? state.prayerTimesResponse.data
                          : null,
                    );
                  },
                ),
                Gap(20.h),
                const SectionHeader(title: "لمسات اليوم"),
                Gap(12.h),
                const DailyTouchesSection(),
                Gap(20.h),
                const SectionHeader(title: "وصول سريع"),
                Gap(12.h),
                const QuickAccessSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
