import 'package:dio/dio.dart';
import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'web_service.g.dart';

@RestApi(baseUrl: 'https://ummahapi.com/')
abstract class WebService {
  factory WebService(Dio dio, {String? baseUrl}) = _WebService;

  @GET('api/moon')
  Future<HijriDateResponse> getHijriDate();
}
