import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/asma_ul_husna/data/models/asma_ul_husna/response/asma_ul_husna_response/asma_ul_husna_response.dart';

class AsmaUlHusnaRepo {
  final WebService webService;

  AsmaUlHusnaRepo({required this.webService});

  Future<AsmaUlHusnaResponse> getNames() async {
    final response = await webService.getAsmaUlHusna();
    return response;
  }
}
