abstract class AyahDetailsStates {}

class AyahDetailsInitialState extends AyahDetailsStates {}

// ---------------- Tafsir ----------------
class AyahDetailsGetTafsirLoadingState extends AyahDetailsStates {}

class AyahDetailsGetTafsirSuccessState extends AyahDetailsStates {}

class AyahDetailsGetTafsirErrorState extends AyahDetailsStates {
  final String error;
  AyahDetailsGetTafsirErrorState({required this.error});
}

// ---------------- Word meanings ----------------
class AyahDetailsGetWordsLoadingState extends AyahDetailsStates {}

class AyahDetailsGetWordsSuccessState extends AyahDetailsStates {}

class AyahDetailsGetWordsErrorState extends AyahDetailsStates {
  final String error;
  AyahDetailsGetWordsErrorState({required this.error});
}

// ---------------- Mutashabihat ----------------
class AyahDetailsGetMutashabihatLoadingState extends AyahDetailsStates {}

class AyahDetailsGetMutashabihatSuccessState extends AyahDetailsStates {}

class AyahDetailsGetMutashabihatErrorState extends AyahDetailsStates {
  final String error;
  AyahDetailsGetMutashabihatErrorState({required this.error});
}

// ---------------- Tabs ----------------
class AyahDetailsChangeTabState extends AyahDetailsStates {}

class AyahDetailsSelectWordState extends AyahDetailsStates {}
