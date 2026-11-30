import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/ayah_mutashabihat_response.dart';
import 'package:elbarara/feature/quran/data/models/ayah_words/response/ayah_words_response/ayah_words_response.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surahs_response.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_response.dart';

class QuranRepo {
  final WebService webService;

  QuranRepo({required this.webService});

  Future<SurahsResponse> getSurahs() async {
    final response = await webService.getSurahs();
    return response;
  }

  Future<TafsirResponse> getTafsir({
    required String tafsir,
    required int surah,
    required int ayah,
  }) async {
    final response = await webService.getTafsir(
      tafsir: tafsir,
      surah: surah,
      ayah: ayah,
    );
    return response;
  }

  Future<AyahWordsResponse> getAyahWords({
    required int surah,
    required int ayah,
  }) async {
    final response = await webService.getAyahWords(surah: surah, ayah: ayah);
    return response;
  }

  Future<AyahMutashabihatResponse> getAyahMutashabihat({
    required int surah,
    required int ayah,
  }) async {
    final response = await webService.getAyahMutashabihat(
      surah: surah,
      ayah: ayah,
    );
    return response;
  }
}
