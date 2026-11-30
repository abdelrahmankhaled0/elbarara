import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/islamic_names/data/models/islamic_names/response/islamic_names_response/islamic_names_response.dart';

class IslamicNamesRepo {
  final WebService webService;

  IslamicNamesRepo({required this.webService});

  Future<IslamicNamesResponse> getNames() async {
    final response = await webService.getIslamicNames();
    return response;
  }
}
