// موقع المستخدم اللي بنحسب عليه المواقيت والقبلة
class UserLocation {
  final double latitude;
  final double longitude;
  final String cityName;

  const UserLocation({
    required this.latitude,
    required this.longitude,
    required this.cityName,
  });
}
