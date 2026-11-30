import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/request/agriculture_zakat_request.dart';
import 'package:elbarara/feature/zakat/data/models/agriculture_zakat/response/agriculture_zakat_response/agriculture_zakat_data.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/request/zakat_calculate_request.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_calculate/response/zakat_calculate_response/zakat_calculate_data.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_data.dart';
import 'package:elbarara/feature/zakat/data/repo/zakat_repo.dart';
import 'package:elbarara/feature/zakat/presentation/cubit/zakat_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCubit extends Cubit<ZakatStates> {
  ZakatCubit({required this.zakatRepo}) : super(ZakatInitialState());
  static ZakatCubit get(BuildContext context) => BlocProvider.of(context);

  final ZakatRepo zakatRepo;

  // الـ controllers بتاعة الخانات
  final cashController = TextEditingController();
  final goldGramsController = TextEditingController();
  final businessGoodsController = TextEditingController();
  final liabilitiesController = TextEditingController();
  final harvestValueController = TextEditingController();

  int currentTab = 0; // 0 = زكاة المال ، 1 = زكاة الزروع
  String waterSource = "rain"; // rain = ١٠٪ ، irrigation = ٥٪

  ZakatPricesData? prices;
  ZakatCalculateData? moneyResult;
  AgricultureZakatData? agricultureResult;

  void changeTab(int index) {
    currentTab = index;
    emit(ZakatChangeTabState());
  }

  void changeWaterSource(String source) {
    waterSource = source;
    emit(ZakatChangeWaterSourceState());
  }

  Future<void> getPrices() async {
    emit(ZakatGetPricesLoadingState());
    try {
      final response = await zakatRepo.getPrices();
      prices = response.data;
      emit(ZakatGetPricesSuccessState());
    } on Exception catch (e) {
      emit(ZakatGetPricesErrorState(error: e.toString()));
    }
  }

  // الخانة الفاضية = صفر
  double _valueOf(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0;
  }

  Future<void> calculate() async {
    emit(ZakatCalculateLoadingState());
    try {
      if (currentTab == 0) {
        final response = await zakatRepo.calculateZakat(
          ZakatCalculateRequest(
            cash: _valueOf(cashController),
            goldGrams: _valueOf(goldGramsController),
            businessGoods: _valueOf(businessGoodsController),
            liabilities: _valueOf(liabilitiesController),
            currency: AppConstants.currency,
          ),
        );
        moneyResult = response.data;
      } else {
        final response = await zakatRepo.calculateAgricultureZakat(
          AgricultureZakatRequest(
            value: _valueOf(harvestValueController),
            waterSource: waterSource,
          ),
        );
        agricultureResult = response.data;
      }
      emit(ZakatCalculateSuccessState());
    } on Exception catch (e) {
      emit(ZakatCalculateErrorState(error: e.toString()));
    }
  }

  @override
  Future<void> close() {
    cashController.dispose();
    goldGramsController.dispose();
    businessGoodsController.dispose();
    liabilitiesController.dispose();
    harvestValueController.dispose();
    return super.close();
  }
}
