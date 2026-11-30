import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';

// بتحوّل الوقت من "14:35" لـ "٠٢:٣٥ م"
String formatPrayerTime(String? time) {
  if (time == null || !time.contains(":")) return "--:--";
  final parts = time.split(":");
  final hour = int.parse(parts[0]);
  final minute = parts[1];
  final period = hour < 12 ? "ص" : "م";
  final hour12 = hour % 12 == 0 ? 12 : hour % 12;
  return toArabicDigits("${hour12.toString().padLeft(2, '0')}:$minute $period");
}

// بتحوّل المدة لشكل "٠١:٢٤:٣٩"
String formatCountdown(Duration duration) {
  if (duration.isNegative) duration = Duration.zero;
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = twoDigits(duration.inHours);
  final minutes = twoDigits(duration.inMinutes.remainder(60));
  final seconds = twoDigits(duration.inSeconds.remainder(60));
  return toArabicDigits("$hours:$minutes:$seconds");
}

// بتحوّل "16:55" لـ "٤:٥٥" (من غير ص/م) للجدول الشهري
String formatShortTime(String? time) {
  if (time == null || !time.contains(":")) return "-";
  final parts = time.split(":");
  final hour = int.parse(parts[0]);
  final hour12 = hour % 12 == 0 ? 12 : hour % 12;
  return toArabicDigits("$hour12:${parts[1]}");
}
