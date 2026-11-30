import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit({required this.homeRepo}) : super(HomeInitialStates());
  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  final HomeRepo homeRepo;
  late HijriDateResponse hijriDateResponse;

  Future<void> getHijriDate() async {
    emit(HomeGetHijriDateLoadingState());
    try {
      final response = await homeRepo.getHijriDate();
      
      hijriDateResponse = response;
      emit(HomeGetHijriDateSuccessState(hijriDateResponse: hijriDateResponse));
    } on Exception catch (e) {
      emit(HomeGetHijriDateErrorState(error: e.toString()));
    }
  }
}
