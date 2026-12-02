abstract class QuranIndexStates {}

class QuranIndexInitialState extends QuranIndexStates {}

class QuranIndexChangeTabState extends QuranIndexStates {}

// ---------------- Surahs ----------------
class QuranIndexGetSurahsLoadingState extends QuranIndexStates {}

class QuranIndexGetSurahsSuccessState extends QuranIndexStates {}

class QuranIndexGetSurahsErrorState extends QuranIndexStates {
  final String error;
  QuranIndexGetSurahsErrorState({required this.error});
}

// ---------------- Reciters ----------------
class QuranIndexGetRecitersSuccessState extends QuranIndexStates {}

class QuranIndexGetRecitersErrorState extends QuranIndexStates {
  final String error;
  QuranIndexGetRecitersErrorState({required this.error});
}

class QuranIndexChangeReciterState extends QuranIndexStates {}

// ---------------- Search ----------------
class QuranIndexSearchState extends QuranIndexStates {}

class QuranIndexSearchAyatLoadingState extends QuranIndexStates {}

class QuranIndexSearchAyatSuccessState extends QuranIndexStates {}

class QuranIndexSearchAyatErrorState extends QuranIndexStates {
  final String error;
  QuranIndexSearchAyatErrorState({required this.error});
}

// ---------------- Last read ----------------
class QuranIndexLastReadChangedState extends QuranIndexStates {}

// ---------------- Downloads ----------------
class QuranIndexDownloadErrorState extends QuranIndexStates {}
