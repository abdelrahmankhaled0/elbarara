import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_response.dart';

class QiblaRepo {
  final WebService webService;
  final UserSettingsService userSettingsService;

  QiblaRepo({required this.webService, required this.userSettingsService});

  String get cityName => userSettingsService.location.cityName;

  Future<QiblaResponse> getQibla() async {
    final location = userSettingsService.location;
    final response = await webService.getQibla(
      lat: location.latitude,
      lng: location.longitude,
    );
    return response;
  }
}
