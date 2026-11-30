import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_response.dart';

abstract class QiblaStates {}

class QiblaInitialState extends QiblaStates {}

class QiblaGetDirectionLoadingState extends QiblaStates {}

class QiblaGetDirectionSuccessState extends QiblaStates {
  final QiblaResponse qiblaResponse;
  QiblaGetDirectionSuccessState({required this.qiblaResponse});
}

class QiblaGetDirectionErrorState extends QiblaStates {
  final String error;
  QiblaGetDirectionErrorState({required this.error});
}
