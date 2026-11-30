abstract class PrayerTimesStates {}

class PrayerTimesInitialState extends PrayerTimesStates {}

class PrayerTimesChangeTabState extends PrayerTimesStates {}

// ---------------- Today ----------------
class PrayerTimesGetTodayLoadingState extends PrayerTimesStates {}

class PrayerTimesGetTodaySuccessState extends PrayerTimesStates {}

class PrayerTimesGetTodayErrorState extends PrayerTimesStates {
  final String error;
  PrayerTimesGetTodayErrorState({required this.error});
}

// ---------------- Monthly ----------------
class PrayerTimesGetMonthLoadingState extends PrayerTimesStates {}

class PrayerTimesGetMonthSuccessState extends PrayerTimesStates {}

class PrayerTimesGetMonthErrorState extends PrayerTimesStates {
  final String error;
  PrayerTimesGetMonthErrorState({required this.error});
}

// ---------------- Ramadan ----------------
class PrayerTimesGetRamadanLoadingState extends PrayerTimesStates {}

class PrayerTimesGetRamadanSuccessState extends PrayerTimesStates {}

class PrayerTimesGetRamadanErrorState extends PrayerTimesStates {
  final String error;
  PrayerTimesGetRamadanErrorState({required this.error});
}

// ---------------- Methods ----------------
class PrayerTimesGetMethodsSuccessState extends PrayerTimesStates {}

class PrayerTimesGetMethodsErrorState extends PrayerTimesStates {
  final String error;
  PrayerTimesGetMethodsErrorState({required this.error});
}

class PrayerTimesChangeMethodState extends PrayerTimesStates {}

// ---------------- Location ----------------
class PrayerTimesUpdateLocationLoadingState extends PrayerTimesStates {}

class PrayerTimesUpdateLocationSuccessState extends PrayerTimesStates {}

class PrayerTimesUpdateLocationErrorState extends PrayerTimesStates {
  final String error;
  PrayerTimesUpdateLocationErrorState({required this.error});
}
