import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';

class HomeRepo {
  final WebService webService;

  HomeRepo({required this.webService});

  Future<HijriDateResponse> getHijriDate() async {
    final response = await webService.getHijriDate();
    return response;
  }
}
