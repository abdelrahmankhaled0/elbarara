abstract class QuranReaderStates {}

class QuranReaderInitialState extends QuranReaderStates {}

class QuranReaderLoadingState extends QuranReaderStates {}

class QuranReaderSuccessState extends QuranReaderStates {}

class QuranReaderErrorState extends QuranReaderStates {
  final String error;
  QuranReaderErrorState({required this.error});
}

class QuranReaderChangeModeState extends QuranReaderStates {}

class QuranReaderSelectAyahState extends QuranReaderStates {}

class QuranReaderMarksChangedState extends QuranReaderStates {}
