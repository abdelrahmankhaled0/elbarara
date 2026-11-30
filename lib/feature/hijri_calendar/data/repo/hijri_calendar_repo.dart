import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/date_conversion/response/date_conversion_response/date_conversion_response.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/islamic_events/response/islamic_events_response/islamic_events_response.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/moon_phases/response/moon_phases_response/moon_phases_response.dart';

class HijriCalendarRepo {
  final WebService webService;

  HijriCalendarRepo({required this.webService});

  Future<DateConversionResponse> convertToHijri(DateTime date) async {
    final formatted =
        "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
    final response = await webService.convertToHijri(date: formatted);
    return response;
  }

  Future<DateConversionResponse> convertToGregorian({
    required int year,
    required int month,
    required int day,
  }) async {
    final response = await webService.convertToGregorian(
      year: year,
      month: month,
      day: day,
    );
    return response;
  }

  Future<IslamicEventsResponse> getIslamicEvents() async {
    final response = await webService.getIslamicEvents();
    return response;
  }

  Future<MoonPhasesResponse> getMoonPhases() async {
    final response = await webService.getMoonPhases();
    return response;
  }
}
