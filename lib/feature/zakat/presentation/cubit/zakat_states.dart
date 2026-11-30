abstract class ZakatStates {}

class ZakatInitialState extends ZakatStates {}

// ---------------- Prices ----------------
class ZakatGetPricesLoadingState extends ZakatStates {}

class ZakatGetPricesSuccessState extends ZakatStates {}

class ZakatGetPricesErrorState extends ZakatStates {
  final String error;
  ZakatGetPricesErrorState({required this.error});
}

// ---------------- Calculate ----------------
class ZakatCalculateLoadingState extends ZakatStates {}

class ZakatCalculateSuccessState extends ZakatStates {}

class ZakatCalculateErrorState extends ZakatStates {
  final String error;
  ZakatCalculateErrorState({required this.error});
}

// ---------------- Tabs ----------------
class ZakatChangeTabState extends ZakatStates {}

class ZakatChangeWaterSourceState extends ZakatStates {}
