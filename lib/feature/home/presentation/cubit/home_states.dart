import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';

abstract class HomeStates {}

class HomeInitialStates extends HomeStates {}

// ---------------- Hijri Date ----------------
class HomeGetHijriDateLoadingState extends HomeStates {}

class HomeGetHijriDateSuccessState extends HomeStates {
  final HijriDateResponse hijriDateResponse;

  new({required this.hijriDateResponse});
}

class HomeGetHijriDateErrorState extends HomeStates {
  final String error;
  HomeGetHijriDateErrorState({required this.error});
}

// ---------------- Prayer Times ----------------
class HomeGetPrayerTimesLoadingState extends HomeStates {}

class HomeGetPrayerTimesSuccessState extends HomeStates {
  final PrayerTimesResponse prayerTimesResponse;

  HomeGetPrayerTimesSuccessState({required this.prayerTimesResponse});
}

class HomeGetPrayerTimesErrorState extends HomeStates {
  final String error;
  HomeGetPrayerTimesErrorState({required this.error});
}

// ---------------- Daily Touches (لمسات اليوم) ----------------
class HomeGetDailyTouchesLoadingState extends HomeStates {}

class HomeGetDailyTouchesSuccessState extends HomeStates {}

class HomeGetDailyTouchesErrorState extends HomeStates {
  final String error;
  HomeGetDailyTouchesErrorState({required this.error});
}

// ---------------- Bookmark ----------------
class HomeToggleAyahBookmarkState extends HomeStates {
  final bool isBookmarked;
  HomeToggleAyahBookmarkState({required this.isBookmarked});
}
