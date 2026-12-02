import 'dart:convert';

// تذكير بالأذكار في وقت ثابت كل يوم (الصباح، المساء، النوم، أو تذكير من المستخدم)
class AzkarReminder {
  final String id;
  final String title;
  final bool enabled;
  final int hour;
  final int minute;
  // قسم الأذكار اللي يتفتح لما يدوس على الإشعار (morning, evening, sleep...)
  // null = كل الأذكار
  final String? category;

  const AzkarReminder({
    required this.id,
    required this.title,
    required this.enabled,
    required this.hour,
    required this.minute,
    this.category,
  });

  AzkarReminder copyWith({
    String? title,
    bool? enabled,
    int? hour,
    int? minute,
  }) {
    return AzkarReminder(
      id: id,
      title: title ?? this.title,
      enabled: enabled ?? this.enabled,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      category: category,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'enabled': enabled,
    'hour': hour,
    'minute': minute,
    'category': category,
  };

  factory AzkarReminder.fromJson(Map<String, dynamic> json) {
    return AzkarReminder(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      enabled: json['enabled'] as bool? ?? false,
      hour: json['hour'] as int? ?? 0,
      minute: json['minute'] as int? ?? 0,
      category: json['category'] as String?,
    );
  }

  String encode() => jsonEncode(toJson());

  static AzkarReminder? decode(String? value) {
    if (value == null) return null;
    try {
      return AzkarReminder.fromJson(jsonDecode(value) as Map<String, dynamic>);
    } on FormatException catch (_) {
      return null;
    }
  }
}

// أذكار بعد الصلاة: بعد كل أذان بعدد دقايق يختاره المستخدم
class AfterPrayerAzkarSettings {
  final bool enabled;
  final int delayMinutes;
  final Set<String> prayers;

  const AfterPrayerAzkarSettings({
    required this.enabled,
    required this.delayMinutes,
    required this.prayers,
  });

  static const List<int> delayOptions = [10, 15, 20, 30, 45, 60];

  AfterPrayerAzkarSettings copyWith({
    bool? enabled,
    int? delayMinutes,
    Set<String>? prayers,
  }) {
    return AfterPrayerAzkarSettings(
      enabled: enabled ?? this.enabled,
      delayMinutes: delayMinutes ?? this.delayMinutes,
      prayers: prayers ?? this.prayers,
    );
  }

  String encode() => jsonEncode({
    'enabled': enabled,
    'delay': delayMinutes,
    'prayers': prayers.toList(),
  });

  static AfterPrayerAzkarSettings? decode(String? value) {
    if (value == null) return null;
    try {
      final json = jsonDecode(value) as Map<String, dynamic>;
      return AfterPrayerAzkarSettings(
        enabled: json['enabled'] as bool? ?? false,
        delayMinutes: json['delay'] as int? ?? 20,
        prayers: ((json['prayers'] as List?) ?? []).cast<String>().toSet(),
      );
    } on FormatException catch (_) {
      return null;
    }
  }
}
