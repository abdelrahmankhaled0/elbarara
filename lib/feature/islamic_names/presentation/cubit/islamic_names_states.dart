abstract class IslamicNamesStates {}

class IslamicNamesInitialState extends IslamicNamesStates {}

class IslamicNamesGetNamesLoadingState extends IslamicNamesStates {}

class IslamicNamesGetNamesSuccessState extends IslamicNamesStates {}

class IslamicNamesGetNamesErrorState extends IslamicNamesStates {
  final String error;
  IslamicNamesGetNamesErrorState({required this.error});
}

class IslamicNamesFilterState extends IslamicNamesStates {}
