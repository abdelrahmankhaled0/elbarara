import 'package:elbarara/feature/more/data/repo/more_repo.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_states.dart';
import 'package:elbarara/feature/zakat/data/models/zakat_prices/response/zakat_prices_response/zakat_prices_data.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MoreCubit extends Cubit<MoreStates> {
  MoreCubit({required this.moreRepo}) : super(MoreInitialState());
  static MoreCubit get(BuildContext context) => BlocProvider.of(context);

  final MoreRepo moreRepo;

  ZakatPricesData? prices;
  bool get isAdhanEnabled => moreRepo.isAdhanEnabled;
  Set<String> get enabledPrayers => moreRepo.enabledPrayers;

  Future<void> getPrices() async {
    try {
      final response = await moreRepo.getZakatPrices();
      prices = response.data;
      emit(MoreGetPricesSuccessState());
    } on Exception catch (_) {
      emit(MoreGetPricesErrorState());
    }
  }

  Future<void> toggleAdhan(bool enabled) async {
    final success = await moreRepo.setAdhanEnabled(enabled);
    emit(success ? MoreAdhanChangedState() : MoreAdhanPermissionDeniedState());
  }

  Future<void> togglePrayer(String prayerKey, bool enabled) async {
    await moreRepo.setPrayerEnabled(prayerKey, enabled);
    emit(MoreAdhanChangedState());
  }
}
