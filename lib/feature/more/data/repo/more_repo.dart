import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_response.dart';

class MoreRepo {
  final WebService webService;
  final AdhanSchedulerService adhanSchedulerService;

  MoreRepo({required this.webService, required this.adhanSchedulerService});

  Future<ZakatPricesResponse> getZakatPrices() async {
    final response = await webService.getZakatPrices(
      currency: AppConstants.currency,
    );
    return response;
  }

  // ---------------- Adhan notifications ----------------
  bool get isAdhanEnabled => adhanSchedulerService.isEnabled;
  Set<String> get enabledPrayers => adhanSchedulerService.enabledPrayers;

  Future<bool> setAdhanEnabled(bool enabled) =>
      adhanSchedulerService.setEnabled(enabled);

  Future<void> setPrayerEnabled(String prayerKey, bool enabled) =>
      adhanSchedulerService.setPrayerEnabled(prayerKey, enabled);
}
