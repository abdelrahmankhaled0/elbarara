import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/azkar/data/models/all_duas/response/all_duas_response/all_duas_response.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_collections/response/hadith_collections_response/hadith_collections_response.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_page/response/hadith_page_response/hadith_page_response.dart';

class AzkarRepo {
  final WebService webService;

  AzkarRepo({required this.webService});

  Future<AllDuasResponse> getAllDuas() async {
    final response = await webService.getAllDuas();
    return response;
  }

  Future<HadithCollectionsResponse> getHadithCollections() async {
    final response = await webService.getHadithCollections();
    return response;
  }

  Future<HadithPageResponse> getHadithPage({
    required String collection,
    required int page,
  }) async {
    final response = await webService.getHadithPage(
      collection: collection,
      page: page,
    );
    return response;
  }

  Future<HadithPageResponse> searchHadith({
    required String query,
    String? collection,
  }) async {
    final response = await webService.searchHadith(
      query: query,
      collection: collection,
    );
    return response;
  }
}
