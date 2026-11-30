abstract class AzkarStates {}

class AzkarInitialState extends AzkarStates {}

class AzkarChangeTabState extends AzkarStates {}

// ---------------- Duas ----------------
class AzkarGetDuasLoadingState extends AzkarStates {}

class AzkarGetDuasSuccessState extends AzkarStates {}

class AzkarGetDuasErrorState extends AzkarStates {
  final String error;
  AzkarGetDuasErrorState({required this.error});
}

class AzkarFilterDuasState extends AzkarStates {}

// عدّاد التسبيح اتغيّر
class AzkarCounterChangedState extends AzkarStates {}

// ---------------- Hadith ----------------
class AzkarGetCollectionsSuccessState extends AzkarStates {}

class AzkarGetCollectionsErrorState extends AzkarStates {
  final String error;
  AzkarGetCollectionsErrorState({required this.error});
}

class AzkarGetHadithsLoadingState extends AzkarStates {}

class AzkarLoadMoreHadithsLoadingState extends AzkarStates {}

class AzkarGetHadithsSuccessState extends AzkarStates {}

class AzkarGetHadithsErrorState extends AzkarStates {
  final String error;
  AzkarGetHadithsErrorState({required this.error});
}
