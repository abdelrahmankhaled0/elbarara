import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/request/agriculture_zakat_request.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/response/agriculture_zakat_response/agriculture_zakat_response.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/request/zakat_calculate_request.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/response/zakat_calculate_response/zakat_calculate_response.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_response.dart';

class ZakatRepo {
  final WebService webService;

  ZakatRepo({required this.webService});

  Future<ZakatPricesResponse> getPrices() async {
    final response = await webService.getZakatPrices(
      currency: AppConstants.currency,
    );
    return response;
  }

  Future<ZakatCalculateResponse> calculateZakat(
    ZakatCalculateRequest request,
  ) async {
    final response = await webService.calculateZakat(request);
    return response;
  }

  Future<AgricultureZakatResponse> calculateAgricultureZakat(
    AgricultureZakatRequest request,
  ) async {
    final response = await webService.calculateAgricultureZakat(request);
    return response;
  }
}
