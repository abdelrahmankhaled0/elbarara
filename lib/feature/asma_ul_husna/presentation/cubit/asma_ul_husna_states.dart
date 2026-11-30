abstract class AsmaUlHusnaStates {}

class AsmaUlHusnaInitialState extends AsmaUlHusnaStates {}

class AsmaUlHusnaGetNamesLoadingState extends AsmaUlHusnaStates {}

class AsmaUlHusnaGetNamesSuccessState extends AsmaUlHusnaStates {}

class AsmaUlHusnaGetNamesErrorState extends AsmaUlHusnaStates {
  final String error;
  AsmaUlHusnaGetNamesErrorState({required this.error});
}

class AsmaUlHusnaSearchState extends AsmaUlHusnaStates {}
