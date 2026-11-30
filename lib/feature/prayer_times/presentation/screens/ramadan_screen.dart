import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:elbarara/feature/prayer_times/presentation/widgets/ramadan_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// جدول رمضان كشاشة لوحدها (من تاب المزيد) — نفس RamadanTab بتاع شاشة المواقيت
class RamadanScreen extends StatelessWidget {
  const RamadanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: "جدول رمضان",
              subtitle: PrayerTimesCubit.get(context).cityName,
            ),
            Expanded(
              child: BlocBuilder<PrayerTimesCubit, PrayerTimesStates>(
                builder: (context, state) => SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                  child: RamadanTab(state: state),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
