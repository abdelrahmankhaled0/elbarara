import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_response.dart';

class QiblaRepo {
  final WebService webService;

  QiblaRepo({required this.webService});

  Future<QiblaResponse> getQibla() async {
    final response = await webService.getQibla(
      lat: AppConstants.latitude,
      lng: AppConstants.longitude,
    );
    return response;
  }
}
