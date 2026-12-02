import 'package:elbarara/feature/qibla/data/repo/qibla_repo.dart';
import 'package:elbarara/feature/qibla/presentation/cubit/qibla_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class QiblaCubit extends Cubit<QiblaStates> {
  QiblaCubit({required this.qiblaRepo}) : super(QiblaInitialState());
  static QiblaCubit get(BuildContext context) => BlocProvider.of(context);

  final QiblaRepo qiblaRepo;

  String get cityName => qiblaRepo.cityName;

  Future<double> getMagneticDeclination() => qiblaRepo.getMagneticDeclination();

  Future<void> getQibla() async {
    emit(QiblaGetDirectionLoadingState());
    try {
      final response = await qiblaRepo.getQibla();
      emit(QiblaGetDirectionSuccessState(qiblaResponse: response));
    } on Exception catch (e) {
      emit(QiblaGetDirectionErrorState(error: e.toString()));
    }
  }
}
