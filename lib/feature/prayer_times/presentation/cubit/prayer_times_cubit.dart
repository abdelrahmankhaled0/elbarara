import 'dart:async';

import 'package:elbarara/core/utils/prayer_methods.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_data.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/prayer_day.dart';
import 'package:elbarara/feature/prayer_times/data/models/prayer_methods/response/prayer_methods_response/prayer_method.dart';
import 'package:elbarara/feature/prayer_times/data/models/ramadan/response/ramadan_response/ramadan_data.dart';
import 'package:elbarara/feature/prayer_times/data/repo/prayer_times_repo.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class PrayerTimesCubit extends Cubit<PrayerTimesStates> {
  PrayerTimesCubit({required this.prayerTimesRepo})
    : super(PrayerTimesInitialState()) {
    // لو الموقع أو طريقة الحساب اتغيروا (من هنا أو من شاشة تانية) نحمّل من جديد
    settingsSubscription = prayerTimesRepo.onSettingsChanged.listen(
      (_) => reloadAll(),
    );
  }
  static PrayerTimesCubit get(BuildContext context) => BlocProvider.of(context);

  final PrayerTimesRepo prayerTimesRepo;
  StreamSubscription<void>? settingsSubscription;

  String get cityName => prayerTimesRepo.cityName;
  String get prayerMethod => prayerTimesRepo.prayerMethod;
  String get prayerMethodName => prayerTimesRepo.prayerMethodName;

  int currentTab = 0; // 0 = اليوم ، 1 = الشهري ، 2 = رمضان

  PrayerTimesData? today;

  DateTime selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);
  List<PrayerDay>? monthDays;

  RamadanData? ramadan;

  List<PrayerMethod>? methods;

  void changeTab(int index) {
    currentTab = index;
    emit(PrayerTimesChangeTabState());
    // بنحمّل داتا التاب أول مرة يتفتح بس
    if (index == 1 && monthDays == null) getMonth();
    if (index == 2 && ramadan == null) getRamadan();
  }

  Future<void> reloadAll() async {
    monthDays = null;
    ramadan = null;
    await getToday();
    if (currentTab == 1) await getMonth();
    if (currentTab == 2) await getRamadan();
  }

  Future<void> getToday() async {
    emit(PrayerTimesGetTodayLoadingState());
    try {
      final response = await prayerTimesRepo.getTodayPrayerTimes();
      today = response.data;
      emit(PrayerTimesGetTodaySuccessState());
    } on Exception catch (e) {
      emit(PrayerTimesGetTodayErrorState(error: e.toString()));
    }
  }

  // ---------------- Monthly ----------------
  void nextMonth() {
    selectedMonth = DateTime(selectedMonth.year, selectedMonth.month + 1);
    getMonth();
  }

  void previousMonth() {
    selectedMonth = DateTime(selectedMonth.year, selectedMonth.month - 1);
    getMonth();
  }

  Future<void> getMonth() async {
    emit(PrayerTimesGetMonthLoadingState());
    monthDays = null;
    try {
      final response = await prayerTimesRepo.getMonthlyPrayerTimes(
        month: selectedMonth.month,
        year: selectedMonth.year,
      );
      monthDays = response.data?.days ?? [];
      emit(PrayerTimesGetMonthSuccessState());
    } on Exception catch (e) {
      emit(PrayerTimesGetMonthErrorState(error: e.toString()));
    }
  }

  // ---------------- Ramadan ----------------
  // بنجيب رمضان السنة دي، ولو خلص خلاص بنجيب رمضان السنة الجاية
  Future<void> getRamadan() async {
    emit(PrayerTimesGetRamadanLoadingState());
    try {
      final now = DateTime.now();
      var response = await prayerTimesRepo.getRamadan(year: now.year);
      final end = DateTime.tryParse(response.data?.ramadanEnd ?? "");
      if (end != null && end.isBefore(DateTime(now.year, now.month, now.day))) {
        response = await prayerTimesRepo.getRamadan(year: now.year + 1);
      }
      ramadan = response.data;
      emit(PrayerTimesGetRamadanSuccessState());
    } on Exception catch (e) {
      emit(PrayerTimesGetRamadanErrorState(error: e.toString()));
    }
  }

  // ---------------- Methods ----------------
  Future<void> getMethods() async {
    if (methods != null) return;
    try {
      final response = await prayerTimesRepo.getPrayerMethods();
      // بنعرض الطرق اللي ليها اسم عربي بس (الـ API فيها تكرار وأسماء مذاهب)
      methods = (response.data?.methods ?? [])
          .where((method) => PrayerMethods.arabicNames.containsKey(method.key))
          .toList();
      emit(PrayerTimesGetMethodsSuccessState());
    } on Exception catch (e) {
      emit(PrayerTimesGetMethodsErrorState(error: e.toString()));
    }
  }

  Future<void> changeMethod(String method) async {
    if (method == prayerMethod) return;
    await prayerTimesRepo.setPrayerMethod(method);
    emit(PrayerTimesChangeMethodState());
  }

  // ---------------- Location ----------------
  Future<void> updateLocation() async {
    emit(PrayerTimesUpdateLocationLoadingState());
    try {
      await prayerTimesRepo.updateLocation();
      emit(PrayerTimesUpdateLocationSuccessState());
    } on Exception catch (e) {
      emit(PrayerTimesUpdateLocationErrorState(error: e.toString()));
    }
  }

  @override
  Future<void> close() {
    settingsSubscription?.cancel();
    return super.close();
  }
}
