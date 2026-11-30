import 'package:elbarara/feature/hijri_calendar/data/models/islamic_events/response/islamic_events_response/islamic_event.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/moon_phases/response/moon_phases_response/expected_crescent.dart';
import 'package:elbarara/feature/hijri_calendar/data/repo/hijri_calendar_repo.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HijriCalendarCubit extends Cubit<HijriCalendarStates> {
  HijriCalendarCubit({required this.hijriCalendarRepo})
    : super(HijriCalendarInitialState());
  static HijriCalendarCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final HijriCalendarRepo hijriCalendarRepo;

  // النهارده بالهجري
  int todayYear = 0;
  int todayMonth = 0;
  int todayDay = 0;

  // الشهر الهجري المعروض
  int displayedYear = 0;
  int displayedMonth = 0;
  DateTime? monthStart; // أول يوم في الشهر بالميلادي
  int daysInMonth = 30;

  List<IslamicEvent> events = [];
  // الأحداث الجاية ومعاها عدد الأيام الباقية
  List<({IslamicEvent event, int daysLeft})> upcomingEvents = [];
  List<ExpectedCrescent> crescents = [];

  // المحوّل
  int converterMode = 0; // 0 = ميلادي ← هجري ، 1 = هجري ← ميلادي
  final dayController = TextEditingController();
  final monthController = TextEditingController();
  final yearController = TextEditingController();
  String? convertResult;

  bool get isCurrentMonth =>
      displayedYear == todayYear && displayedMonth == todayMonth;

  Set<int> get eventDaysInMonth => events
      .where((event) => event.month == displayedMonth)
      .map((event) => event.day ?? 0)
      .toSet();

  Future<void> init() async {
    emit(HijriCalendarLoadingState());
    try {
      final eventsResponse = await hijriCalendarRepo.getIslamicEvents();
      final hijri = eventsResponse.data?.currentHijriDate?.hijri;
      todayYear = hijri?.year ?? 1448;
      todayMonth = hijri?.month ?? 1;
      todayDay = hijri?.day ?? 1;
      displayedYear = todayYear;
      displayedMonth = todayMonth;
      events = eventsResponse.data?.events ?? [];

      // المحوّل بيبدأ بتاريخ النهارده
      final now = DateTime.now();
      dayController.text = now.day.toString();
      monthController.text = now.month.toString();
      yearController.text = now.year.toString();

      await Future.wait([
        _loadMonthStart(),
        _loadUpcomingEvents(),
        _loadCrescents(),
      ]);
      emit(HijriCalendarSuccessState());
    } on Exception catch (e) {
      emit(HijriCalendarErrorState(error: e.toString()));
    }
  }

  Future<void> _loadMonthStart() async {
    final response = await hijriCalendarRepo.convertToGregorian(
      year: displayedYear,
      month: displayedMonth,
      day: 1,
    );
    monthStart = DateTime.tryParse(response.data?.gregorian?.date ?? "");
    daysInMonth = response.data?.hijri?.daysInMonth ?? 30;
  }

  // أقرب ٣ مناسبات بعد النهارده
  Future<void> _loadUpcomingEvents() async {
    final sorted = [...events]
      ..sort((a, b) {
        final byMonth = (a.month ?? 0).compareTo(b.month ?? 0);
        return byMonth != 0 ? byMonth : (a.day ?? 0).compareTo(b.day ?? 0);
      });
    bool isAfterToday(IslamicEvent e) =>
        (e.month ?? 0) > todayMonth ||
        ((e.month ?? 0) == todayMonth && (e.day ?? 0) >= todayDay);
    // اللي فاضل السنة دي، وبعدهم أول السنة الجاية
    final next = [
      ...sorted.where(isAfterToday).map((e) => (event: e, year: todayYear)),
      ...sorted
          .where((e) => !isAfterToday(e))
          .map((e) => (event: e, year: todayYear + 1)),
    ].take(3);

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    upcomingEvents = await Future.wait(
      next.map((item) async {
        final response = await hijriCalendarRepo.convertToGregorian(
          year: item.year,
          month: item.event.month ?? 1,
          day: item.event.day ?? 1,
        );
        final date = DateTime.tryParse(response.data?.gregorian?.date ?? "");
        return (
          event: item.event,
          daysLeft: date == null ? 0 : date.difference(todayDate).inDays,
        );
      }),
    );
  }

  Future<void> _loadCrescents() async {
    final response = await hijriCalendarRepo.getMoonPhases();
    crescents = (response.data?.newMoons ?? [])
        .map((moon) => moon.expectedCrescent)
        .whereType<ExpectedCrescent>()
        .toList();
  }

  // ---------------- Month navigation ----------------
  Future<void> nextMonth() async {
    if (displayedMonth == 12) {
      displayedMonth = 1;
      displayedYear++;
    } else {
      displayedMonth++;
    }
    await _changeMonth();
  }

  Future<void> previousMonth() async {
    if (displayedMonth == 1) {
      displayedMonth = 12;
      displayedYear--;
    } else {
      displayedMonth--;
    }
    await _changeMonth();
  }

  Future<void> _changeMonth() async {
    emit(HijriCalendarMonthLoadingState());
    try {
      await _loadMonthStart();
      emit(HijriCalendarMonthSuccessState());
    } on Exception catch (e) {
      emit(HijriCalendarMonthErrorState(error: e.toString()));
    }
  }

  // ---------------- Converter ----------------
  void toggleConverterMode() {
    converterMode = converterMode == 0 ? 1 : 0;
    convertResult = null;
    if (converterMode == 1) {
      dayController.text = todayDay.toString();
      monthController.text = todayMonth.toString();
      yearController.text = todayYear.toString();
    } else {
      final now = DateTime.now();
      dayController.text = now.day.toString();
      monthController.text = now.month.toString();
      yearController.text = now.year.toString();
    }
    emit(HijriCalendarChangeConverterModeState());
  }

  Future<void> convert() async {
    final day = int.tryParse(dayController.text.trim());
    final month = int.tryParse(monthController.text.trim());
    final year = int.tryParse(yearController.text.trim());
    if (day == null || month == null || year == null) {
      emit(HijriCalendarConvertErrorState(error: "اكتب اليوم والشهر والسنة"));
      return;
    }
    emit(HijriCalendarConvertLoadingState());
    try {
      if (converterMode == 0) {
        final response = await hijriCalendarRepo.convertToHijri(
          DateTime(year, month, day),
        );
        final hijri = response.data?.hijri;
        convertResult = hijri == null
            ? null
            : "${hijri.day} ${hijri.monthNameArabic ?? ''} ${hijri.year} هـ";
      } else {
        final response = await hijriCalendarRepo.convertToGregorian(
          year: year,
          month: month,
          day: day,
        );
        convertResult = response.data?.gregorian?.date;
      }
      emit(HijriCalendarConvertSuccessState());
    } on Exception catch (e) {
      emit(HijriCalendarConvertErrorState(error: e.toString()));
    }
  }

  @override
  Future<void> close() {
    dayController.dispose();
    monthController.dispose();
    yearController.dispose();
    return super.close();
  }
}
