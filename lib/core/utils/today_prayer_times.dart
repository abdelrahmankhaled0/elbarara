import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_data.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/prayer_day.dart';

// مواقيت النهارده، وبتشتغل أوفلاين:
// لو مفيش نت، المحفوظ من "مواقيت النهارده" ممكن يكون بتاع يوم قديم، فبناخد
// اليوم الصح من مواقيت الشهر المحفوظة. ولما يبقى فيه نت بنحفظ الشهر كله
// (والشهر الجاي لو قربنا من آخر الشهر) عشان يبقى جاهز لو النت قطع
Future<PrayerTimesResponse> fetchTodayPrayerTimes(
  WebService webService, {
  required double lat,
  required double lng,
  required String method,
}) async {
  final now = DateTime.now();
  final today =
      "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

  Future<PrayerDay?> fromMonth(DateTime month) async {
    final response = await webService.getMonthlyPrayerTimes(
      lat: lat,
      lng: lng,
      method: method,
      month: month.month,
      year: month.year,
    );
    return response.data?.days?.where((day) => day.date == today).firstOrNull;
  }

  final response = await webService.getPrayerTimes(
    lat: lat,
    lng: lng,
    method: method,
  );
  if (response.data?.date == today) {
    // بنجهّز مواقيت الشهر في الخلفية (من غير ما نستنى)
    fromMonth(now).ignore();
    if (now.day > 24) {
      webService
          .getMonthlyPrayerTimes(
            lat: lat,
            lng: lng,
            method: method,
            month: DateTime(now.year, now.month + 1).month,
            year: DateTime(now.year, now.month + 1).year,
          )
          .ignore();
    }
    return response;
  }

  // الرد جاي من الحفظ وبتاع يوم تاني
  try {
    final day = await fromMonth(now);
    if (day != null) {
      return PrayerTimesResponse(
        success: true,
        data: PrayerTimesData(
          date: day.date,
          timezone: response.data?.timezone,
          calculationMethod: response.data?.calculationMethod,
          madhab: response.data?.madhab,
          prayerTimes: day.prayerTimes,
          prayerDatetimes: day.prayerDatetimes,
        ),
      );
    }
  } on Exception catch (_) {}
  return response;
}
