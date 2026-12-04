import 'package:dio/dio.dart';
import 'package:elbarara/feature/azkar/data/models/all_duas/response/all_duas_response/all_duas_response.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_collections/response/hadith_collections_response/hadith_collections_response.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_page/response/hadith_page_response/hadith_page_response.dart';
import 'package:elbarara/feature/asma_ul_husna/data/models/asma_ul_husna/response/asma_ul_husna_response/asma_ul_husna_response.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/date_conversion/response/date_conversion_response/date_conversion_response.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/islamic_events/response/islamic_events_response/islamic_events_response.dart';
import 'package:elbarara/feature/hijri_calendar/data/models/moon_phases/response/moon_phases_response/moon_phases_response.dart';
import 'package:elbarara/feature/islamic_names/data/models/islamic_names/response/islamic_names_response/islamic_names_response.dart';
import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/random_allah_name_response.dart';
import 'package:elbarara/feature/home/data/models/random_ayah/response/random_ayah_response/random_ayah_response.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/random_dua_response.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/random_hadith_response.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/ayah_mutashabihat_response.dart';
import 'package:elbarara/feature/mutashabihat/data/models/surah_mutashabihat/response/surah_mutashabihat_response/surah_mutashabihat_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/monthly_prayer_times_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/prayer_methods/response/prayer_methods_response/prayer_methods_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/ramadan/response/ramadan_response/ramadan_response.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_response.dart';
import 'package:elbarara/feature/quran/data/models/ayah_words/response/ayah_words_response/ayah_words_response.dart';
import 'package:elbarara/feature/quran/data/models/juz/response/juz_response/juz_response.dart';
import 'package:elbarara/feature/quran/data/models/quran_search/response/quran_search_response/quran_search_response.dart';
import 'package:elbarara/feature/quran/data/models/reciters/response/reciters_response/reciters_response.dart';
import 'package:elbarara/feature/quran/data/models/surah_audio/response/surah_audio_response/surah_audio_response.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/surah_details_response.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surahs_response.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_data.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_response.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/request/agriculture_zakat_request.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/response/agriculture_zakat_response/agriculture_zakat_response.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/request/zakat_calculate_request.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/response/zakat_calculate_response/zakat_calculate_response.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_response.dart';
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
  });

  // الـ API بتعرف الـ timezone لوحدها من الإحداثيات
  @GET('api/prayer-times/month')
  Future<MonthlyPrayerTimesResponse> getMonthlyPrayerTimes({
    @Query('lat') required double lat,
    @Query('lng') required double lng,
    @Query('method') required String method,
    @Query('month') required int month,
    @Query('year') required int year,
  });

  @GET('api/ramadan/{year}')
  Future<RamadanResponse> getRamadan({
    @Path('year') required int year,
    @Query('lat') required double lat,
    @Query('lng') required double lng,
    @Query('method') required String method,
  });

  @GET('api/prayer-times/methods')
  Future<PrayerMethodsResponse> getPrayerMethods();

  @GET('api/quran/random')
  Future<RandomAyahResponse> getRandomAyah();

  @GET('api/hadith/random')
  Future<RandomHadithResponse> getRandomHadith();

  @GET('api/duas/random')
  Future<RandomDuaResponse> getRandomDua();

  @GET('api/asma-ul-husna/random')
  Future<RandomAllahNameResponse> getRandomAllahName();

  // ---------------- Quran ----------------
  @GET('api/quran/surahs')
  Future<SurahsResponse> getSurahs();

  // translation=sahih_international عشان كل آية ترجع معاها ترجمة واحدة بس مش ١٢
  @GET('api/quran/surah/{number}')
  Future<SurahDetailsResponse> getSurahDetails({
    @Path('number') required int number,
    @Query('translation') String translation = 'sahih_international',
  });

  @GET('api/quran/juz/{number}')
  Future<JuzResponse> getJuz({@Path('number') required int number});

  @GET('api/quran/reciters')
  Future<RecitersResponse> getReciters();

  @GET('api/quran/audio/{surah}')
  Future<SurahAudioResponse> getSurahAudio({
    @Path('surah') required int surah,
    @Query('reciter') required int reciter,
  });

  @GET('api/quran/search')
  Future<QuranSearchResponse> searchQuran({
    @Query('q') required String query,
    @Query('limit') int limit = 30,
  });

  @GET('api/tafsir/{tafsir}/surah/{surah}/ayah/{ayah}')
  Future<TafsirResponse> getTafsir({
    @Path('tafsir') required String tafsir,
    @Path('surah') required int surah,
    @Path('ayah') required int ayah,
  });

  // تفاسير مش موجودة في ummahapi (زي السعدي) من API موقع quran.com المجاني
  // الرد شكله {"tafsir": {"text": "<p>...</p>", ...}} فبنستخدم نفس TafsirData
  @GET('https://api.quran.com/api/v4/tafsirs/{id}/by_ayah/{verseKey}')
  Future<TafsirData> getQuranComTafsir({
    @Path('id') required int id,
    @Path('verseKey') required String verseKey,
  });

  @GET('api/quran/words/{surah}/{ayah}')
  Future<AyahWordsResponse> getAyahWords({
    @Path('surah') required int surah,
    @Path('ayah') required int ayah,
  });

  // ---------------- Mutashabihat ----------------
  @GET('api/quran/mutashabihat/{surah}/{ayah}')
  Future<AyahMutashabihatResponse> getAyahMutashabihat({
    @Path('surah') required int surah,
    @Path('ayah') required int ayah,
  });

  @GET('api/quran/mutashabihat/{surah}')
  Future<SurahMutashabihatResponse> getSurahMutashabihat({
    @Path('surah') required int surah,
    @Query('page') required int page,
    @Query('limit') required int limit,
  });

  // ---------------- Qibla ----------------
  @GET('api/qibla')
  Future<QiblaResponse> getQibla({
    @Query('lat') required double lat,
    @Query('lng') required double lng,
  });

  // ---------------- Zakat ----------------
  @GET('api/zakat/prices')
  Future<ZakatPricesResponse> getZakatPrices({
    @Query('currency') required String currency,
  });

  @POST('api/zakat/calculate')
  Future<ZakatCalculateResponse> calculateZakat(
    @Body() ZakatCalculateRequest request,
  );

  @POST('api/zakat/agriculture')
  Future<AgricultureZakatResponse> calculateAgricultureZakat(
    @Body() AgricultureZakatRequest request,
  );

  // ---------------- More ----------------
  @GET('api/asma-ul-husna')
  Future<AsmaUlHusnaResponse> getAsmaUlHusna();

  // الأسماء ٢١٠ بس، فبنجيبهم كلهم مرة واحدة ونفلتر محليًا
  @GET('api/names')
  Future<IslamicNamesResponse> getIslamicNames({
    @Query('limit') int limit = 210,
  });

  // ---------------- Hijri calendar ----------------
  // ميلادي → هجري (date بالشكل YYYY-MM-DD)
  @GET('api/hijri-date')
  Future<DateConversionResponse> convertToHijri({
    @Query('date') required String date,
  });

  // هجري → ميلادي
  @GET('api/gregorian-date')
  Future<DateConversionResponse> convertToGregorian({
    @Query('year') required int year,
    @Query('month') required int month,
    @Query('day') required int day,
  });

  @GET('api/islamic-events')
  Future<IslamicEventsResponse> getIslamicEvents();

  @GET('api/moon/phases')
  Future<MoonPhasesResponse> getMoonPhases({@Query('count') int count = 3});

  // ---------------- Azkar & Hadith ----------------
  // كل الأدعية (١٢٧) والأقسام مرة واحدة، والفلترة بتحصل محليًا
  @GET('api/duas')
  Future<AllDuasResponse> getAllDuas();

  @GET('api/hadith/collections')
  Future<HadithCollectionsResponse> getHadithCollections();

  @GET('api/hadith/{collection}')
  Future<HadithPageResponse> getHadithPage({
    @Path('collection') required String collection,
    @Query('page') required int page,
    @Query('limit') int limit = 20,
  });

  // البحث في نص الحديث الإنجليزي (الـ API مبتدعمش البحث بالعربي)
  @GET('api/hadith/search')
  Future<HadithPageResponse> searchHadith({
    @Query('q') required String query,
    @Query('collection') String? collection,
    @Query('limit') int limit = 30,
  });
}
