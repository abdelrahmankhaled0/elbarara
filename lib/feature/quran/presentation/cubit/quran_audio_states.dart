abstract class QuranAudioStates {}

class QuranAudioInitialState extends QuranAudioStates {}

class QuranAudioLoadingState extends QuranAudioStates {}

class QuranAudioPlayingState extends QuranAudioStates {}

class QuranAudioPausedState extends QuranAudioStates {}

// الآية اللي بتتقري اتغيرت (عشان نلوّنها في المصحف)
class QuranAudioAyahChangedState extends QuranAudioStates {}

class QuranAudioStoppedState extends QuranAudioStates {}

class QuranAudioErrorState extends QuranAudioStates {
  final String error;
  QuranAudioErrorState({required this.error});
}
