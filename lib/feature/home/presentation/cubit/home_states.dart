import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';

abstract class HomeStates {}

class HomeInitialStates extends HomeStates {}

class HomeGetHijriDateLoadingState extends HomeStates {}

class HomeGetHijriDateSuccessState extends HomeStates {
  final HijriDateResponse hijriDateResponse;

  new({required this.hijriDateResponse});
}

class HomeGetHijriDateErrorState extends HomeStates {
  final String error;
  HomeGetHijriDateErrorState({required this.error});
}
