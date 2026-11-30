import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_datetimes.dart';

// الصلوات الخمس بالترتيب (الشروق مش صلاة فمش بنعدّ عليه)
const List<({String key, String name})> fivePrayers = [
  (key: "fajr", name: "الفجر"),
  (key: "dhuhr", name: "الظهر"),
  (key: "asr", name: "العصر"),
  (key: "maghrib", name: "المغرب"),
  (key: "isha", name: "العشاء"),
];

class NextPrayer {
  final String key;
  final String name;
  final DateTime? at;
  final DateTime? previousAt;

  NextPrayer({
    required this.key,
    required this.name,
    required this.at,
    required this.previousAt,
  });

  Duration get remaining {
    final value = at?.difference(DateTime.now()) ?? Duration.zero;
    return value.isNegative ? Duration.zero : value;
  }

  // نسبة الوقت اللي عدّى من الصلاة اللي فاتت للجاية (من 0 لـ 1)
  double get progress {
    if (at == null || previousAt == null) return 0;
    final total = at!.difference(previousAt!).inSeconds;
    final passed = DateTime.now().difference(previousAt!).inSeconds;
    return total == 0 ? 0 : (passed / total).clamp(0.0, 1.0);
  }
}

// بتحدد الصلاة الجاية واللي قبلها (اتنقلت هنا عشان الهوم وشاشة المواقيت يستخدموها)
NextPrayer getNextPrayer(PrayerDatetimes? datetimes) {
  DateTime? timeOf(String key) => switch (key) {
    "fajr" => datetimes?.fajr,
    "dhuhr" => datetimes?.dhuhr,
    "asr" => datetimes?.asr,
    "maghrib" => datetimes?.maghrib,
    _ => datetimes?.isha,
  };

  final now = DateTime.now();
  var nextIndex = fivePrayers.indexWhere((prayer) {
    final at = timeOf(prayer.key);
    return at != null && at.isAfter(now);
  });

  DateTime? nextAt;
  DateTime? previousAt;
  if (nextIndex == -1) {
    // عدّى العشاء: الجاية فجر بكرة
    nextIndex = 0;
    nextAt = timeOf("fajr")?.add(const Duration(days: 1));
    previousAt = timeOf("isha");
  } else {
    nextAt = timeOf(fivePrayers[nextIndex].key);
    previousAt = nextIndex == 0
        ? timeOf("isha")?.subtract(const Duration(days: 1))
        : timeOf(fivePrayers[nextIndex - 1].key);
  }

  return NextPrayer(
    key: fivePrayers[nextIndex].key,
    name: fivePrayers[nextIndex].name,
    at: nextAt,
    previousAt: previousAt,
  );
}
