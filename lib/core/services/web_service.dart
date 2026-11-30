import 'package:dio/dio.dart';
import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/random_allah_name_response.dart';
import 'package:elbarara/feature/home/data/models/random_ayah/response/random_ayah_response/random_ayah_response.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/random_dua_response.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/random_hadith_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'web_service.g.dart';

@RestApi(baseUrl: 'https://ummahapi.com/')
abstract class WebService {
  factory WebService(Dio dio, {String? baseUrl}) = _WebService;

  @GET('api/moon')
  Future<HijriDateResponse> getHijriDate();

  @GET('api/prayer-times')
  Future<PrayerTimesResponse> getPrayerTimes({
    @Query('lat') required double lat,
    @Query('lng') required double lng,
    @Query('method') required String method,
    @Query('timezone') required String timezone,
  });

  @GET('api/quran/random')
  Future<RandomAyahResponse> getRandomAyah();

  @GET('api/hadith/random')
  Future<RandomHadithResponse> getRandomHadith();

  @GET('api/duas/random')
  Future<RandomDuaResponse> getRandomDua();

  @GET('api/asma-ul-husna/random')
  Future<RandomAllahNameResponse> getRandomAllahName();
}
