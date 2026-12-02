import 'package:elbarara/core/models/azkar_reminder.dart';
import 'package:elbarara/feature/qibla/data/repo/qibla_repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calculateQibla', () {
    test('Cairo points south-east (~136°)', () {
      final data = QiblaRepo.calculateQibla(30.0444, 31.2357);
      expect(data.qiblaDirection, closeTo(136.1, 0.5));
      expect(data.compassBearing, 'SE');
      expect(data.distanceKm, closeTo(1290, 20));
    });

    test('London points east-south-east (~119°)', () {
      final data = QiblaRepo.calculateQibla(51.5074, -0.1278);
      expect(data.qiblaDirection, closeTo(118.99, 0.5));
    });
  });

  group('AzkarReminder', () {
    test('encode/decode round trip', () {
      const reminder = AzkarReminder(
        id: 'morning',
        title: 'أذكار الصباح',
        enabled: true,
        hour: 6,
        minute: 45,
        category: 'morning',
      );
      final decoded = AzkarReminder.decode(reminder.encode())!;
      expect(decoded.id, 'morning');
      expect(decoded.enabled, isTrue);
      expect(decoded.hour, 6);
      expect(decoded.minute, 45);
      expect(decoded.category, 'morning');
    });

    test('decode ignores broken values', () {
      expect(AzkarReminder.decode('not json'), isNull);
      expect(AzkarReminder.decode(null), isNull);
    });

    test('after-prayer settings round trip', () {
      const settings = AfterPrayerAzkarSettings(
        enabled: true,
        delayMinutes: 30,
        prayers: {'fajr', 'isha'},
      );
      final decoded = AfterPrayerAzkarSettings.decode(settings.encode())!;
      expect(decoded.delayMinutes, 30);
      expect(decoded.prayers, {'fajr', 'isha'});
    });
  });
}
