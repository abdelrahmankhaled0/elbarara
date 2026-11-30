abstract class MutashabihatStates {}

class MutashabihatInitialState extends MutashabihatStates {}

// ---------------- Surahs ----------------
class MutashabihatGetSurahsSuccessState extends MutashabihatStates {}

class MutashabihatGetSurahsErrorState extends MutashabihatStates {
  final String error;
  MutashabihatGetSurahsErrorState({required this.error});
}

// ---------------- Verses ----------------
class MutashabihatGetVersesLoadingState extends MutashabihatStates {}

class MutashabihatLoadMoreLoadingState extends MutashabihatStates {}

class MutashabihatGetVersesSuccessState extends MutashabihatStates {}

class MutashabihatGetVersesErrorState extends MutashabihatStates {
  final String error;
  MutashabihatGetVersesErrorState({required this.error});
}
