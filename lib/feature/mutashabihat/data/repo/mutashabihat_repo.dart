import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/mutashabihat/data/models/surah_mutashabihat/response/surah_mutashabihat_response/surah_mutashabihat_response.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surahs_response.dart';

class MutashabihatRepo {
  final WebService webService;

  MutashabihatRepo({required this.webService});

  Future<SurahsResponse> getSurahs() async {
    final response = await webService.getSurahs();
    return response;
  }

  Future<SurahMutashabihatResponse> getSurahMutashabihat({
    required int surah,
    required int page,
  }) async {
    final response = await webService.getSurahMutashabihat(
      surah: surah,
      page: page,
      limit: 20,
    );
    return response;
  }
}
