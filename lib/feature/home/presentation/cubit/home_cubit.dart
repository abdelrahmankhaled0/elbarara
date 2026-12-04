import 'dart:async';

import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/random_allah_name_response.dart';
import 'package:elbarara/feature/home/data/models/random_ayah/response/random_ayah_response/random_ayah_response.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/random_dua_response.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/random_hadith_response.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit({required this.homeRepo}) : super(HomeInitialStates()) {
    // لو الموقع أو طريقة الحساب اتغيروا من أي شاشة، نحدّث المواقيت
    settingsSubscription = homeRepo.onSettingsChanged.listen(
      (_) => getPrayerTimes(),
    );
  }
  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  final HomeRepo homeRepo;
  StreamSubscription<void>? settingsSubscription;

  String get cityName => homeRepo.cityName;
  String get prayerMethodName => homeRepo.prayerMethodName;
  late HijriDateResponse hijriDateResponse;
  PrayerTimesResponse? prayerTimesResponse;

  // لمسات اليوم
  RandomAyahResponse? ayahResponse;
  RandomHadithResponse? hadithResponse;
  RandomDuaResponse? duaResponse;
  RandomAllahNameResponse? allahNameResponse;
  bool isAyahBookmarked = false;

  Future<void> getHijriDate() async {
    emit(HomeGetHijriDateLoadingState());
    try {
      final response = await homeRepo.getHijriDate();

      hijriDateResponse = response;
      emit(HomeGetHijriDateSuccessState(hijriDateResponse: hijriDateResponse));
    } on Exception catch (e) {
      emit(HomeGetHijriDateErrorState(error: e.toString()));
    }
  }

  Future<void> getPrayerTimes() async {
    emit(HomeGetPrayerTimesLoadingState());
    try {
      final response = await homeRepo.getPrayerTimes();

      prayerTimesResponse = response;
      emit(HomeGetPrayerTimesSuccessState(prayerTimesResponse: response));
    } on Exception catch (e) {
      emit(HomeGetPrayerTimesErrorState(error: e.toString()));
    }
  }

  // بنجيب الأربع كروت مع بعض في نفس الوقت (Future.wait) بدل ما نستنى كل واحد لوحده
  Future<void> getDailyTouches() async {
    emit(HomeGetDailyTouchesLoadingState());
    try {
      final results = await Future.wait([
        homeRepo.getRandomAyah(),
        homeRepo.getRandomHadith(),
        homeRepo.getRandomDua(),
        homeRepo.getRandomAllahName(),
      ]);

      ayahResponse = results[0] as RandomAyahResponse;
      hadithResponse = results[1] as RandomHadithResponse;
      duaResponse = results[2] as RandomDuaResponse;
      allahNameResponse = results[3] as RandomAllahNameResponse;
      _updateAyahMarked();
      emit(HomeGetDailyTouchesSuccessState());
    } on Exception catch (e) {
      emit(HomeGetDailyTouchesErrorState(error: e.toString()));
    }
  }

  void _updateAyahMarked() {
    final surah = ayahResponse?.data?.surah?.number;
    final ayah = ayahResponse?.data?.verse?.ayah;
    isAyahBookmarked =
        surah != null && ayah != null && homeRepo.isAyahMarked(surah, ayah);
  }

  // بعد ما المستخدم يعلّم آية اليوم (أو يشيل علامتها) من شيت التدبر
  void refreshAyahBookmark() {
    _updateAyahMarked();
    emit(HomeToggleAyahBookmarkState(isBookmarked: isAyahBookmarked));
  }

  Future<void> detectLocationIfNeeded() async {
    await homeRepo.detectLocationIfNeeded();
  }

  @override
  Future<void> close() {
    settingsSubscription?.cancel();
    return super.close();
  }
}
