abstract class HijriCalendarStates {}

class HijriCalendarInitialState extends HijriCalendarStates {}

// ---------------- First load ----------------
class HijriCalendarLoadingState extends HijriCalendarStates {}

class HijriCalendarSuccessState extends HijriCalendarStates {}

class HijriCalendarErrorState extends HijriCalendarStates {
  final String error;
  HijriCalendarErrorState({required this.error});
}

// ---------------- Month navigation ----------------
class HijriCalendarMonthLoadingState extends HijriCalendarStates {}

class HijriCalendarMonthSuccessState extends HijriCalendarStates {}

class HijriCalendarMonthErrorState extends HijriCalendarStates {
  final String error;
  HijriCalendarMonthErrorState({required this.error});
}

// ---------------- Converter ----------------
class HijriCalendarChangeConverterModeState extends HijriCalendarStates {}

class HijriCalendarConvertLoadingState extends HijriCalendarStates {}

class HijriCalendarConvertSuccessState extends HijriCalendarStates {}

class HijriCalendarConvertErrorState extends HijriCalendarStates {
  final String error;
  HijriCalendarConvertErrorState({required this.error});
}
