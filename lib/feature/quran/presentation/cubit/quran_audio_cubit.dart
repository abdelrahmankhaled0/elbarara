import 'dart:async';

import 'package:elbarara/core/services/audio_player_service.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع تشغيل التلاوة، متوفر في الأبلكيشن كله (معمول في main.dart)
class QuranAudioCubit extends Cubit<QuranAudioStates> {
  QuranAudioCubit({required this.quranRepo, required this.audioPlayerService})
    : super(QuranAudioInitialState()) {
    _playerStateSubscription = player.playerStateStream.listen(
      _onPlayerStateChanged,
    );
    _indexSubscription = player.currentIndexStream.listen(_onIndexChanged);
  }
  static QuranAudioCubit get(BuildContext context) => BlocProvider.of(context);

  final QuranRepo quranRepo;
  final AudioPlayerService audioPlayerService;
  AudioPlayer get player => audioPlayerService.player;

  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<int?>? _indexSubscription;

  int? currentSurah;
  String? currentSurahName;
  String? reciterName;
  // في وضع "آية آية" بنعرف بنقرا أنهي آية دلوقتي
  bool isAyahMode = false;
  List<int> _playlistAyahs = [];
  int? currentAyah;

  bool get isActive => currentSurah != null;
  bool get isPlaying => player.playing;
  Stream<Duration> get positionStream => player.positionStream;
  Stream<Duration?> get durationStream => player.durationStream;

  // البيانات اللي بتظهر في الإشعار وشاشة القفل
  MediaItem _mediaItem({
    required int surah,
    required String surahName,
    int? ayah,
  }) {
    return MediaItem(
      id: ayah == null ? "surah-$surah" : "ayah-$surah-$ayah",
      title: ayah == null
          ? "سورة $surahName"
          : "سورة $surahName · الآية ${toArabicDigits(ayah.toString())}",
      artist: reciterName ?? "",
      album: "القرآن الكريم",
    );
  }

  void _onPlayerStateChanged(PlayerState playerState) {
    if (!isActive) return;
    if (playerState.processingState == ProcessingState.completed) {
      // خلصت: نرجع للأول ونقف
      player.pause();
      player.seek(Duration.zero, index: 0);
      currentAyah = null;
      emit(QuranAudioPausedState());
    } else if (playerState.playing &&
        playerState.processingState == ProcessingState.ready) {
      emit(QuranAudioPlayingState());
    } else if (!playerState.playing) {
      emit(QuranAudioPausedState());
    }
  }

  void _onIndexChanged(int? index) {
    if (!isAyahMode || index == null || index >= _playlistAyahs.length) return;
    currentAyah = _playlistAyahs[index];
    emit(QuranAudioAyahChangedState());
  }

  Future<void> _prepare(int surah, String surahName) async {
    emit(QuranAudioLoadingState());
    currentSurah = surah;
    currentSurahName = surahName;
    final reciters = await quranRepo.getCachedReciters();
    reciterName = reciters
        .where((reciter) => reciter.id == quranRepo.reciterId)
        .firstOrNull
        ?.nameArabic;
  }

  // تشغيل السورة كلها كملف واحد (من الفهرس)
  Future<void> playSurah(int surah, String surahName) async {
    // لو نفس السورة شغالة، الزرار بيعمل pause/play
    if (currentSurah == surah && !isAyahMode) return togglePlayPause();
    try {
      await _prepare(surah, surahName);
      final audio = await quranRepo.getSurahAudio(surah);
      isAyahMode = false;
      currentAyah = null;
      await player.setAudioSource(
        AudioSource.uri(
          Uri.parse(audio.data!.fullSurahAudio!),
          tag: _mediaItem(surah: surah, surahName: surahName),
        ),
      );
      player.play();
    } on Exception catch (e) {
      _fail(e);
    }
  }

  // تشغيل آية آية (من المصحف) عشان نقدر نلوّن الآية اللي بتتقري
  Future<void> playAyahs(
    int surah,
    String surahName, {
    int startAyah = 1,
    bool onlyOneAyah = false,
  }) async {
    try {
      await _prepare(surah, surahName);
      final audio = await quranRepo.getSurahAudio(surah);
      var ayahs = audio.data?.ayahByAyah ?? [];
      if (ayahs.isEmpty) {
        // بعض القرّاء مفيش لهم ملفات آية آية، فنشغّل السورة كلها
        isAyahMode = false;
        await player.setAudioSource(
          AudioSource.uri(
            Uri.parse(audio.data!.fullSurahAudio!),
            tag: _mediaItem(surah: surah, surahName: surahName),
          ),
        );
        player.play();
        return;
      }
      if (onlyOneAyah) {
        ayahs = ayahs.where((item) => item.ayah == startAyah).toList();
      }
      isAyahMode = true;
      _playlistAyahs = ayahs.map((item) => item.ayah ?? 0).toList();
      final startIndex = onlyOneAyah
          ? 0
          : _playlistAyahs.indexOf(startAyah).clamp(0, ayahs.length - 1);
      await player.setAudioSources(
        ayahs
            .map(
              (item) => AudioSource.uri(
                Uri.parse(item.audioUrl!),
                // كل آية ليها عنوانها في الإشعار (وأزرار التالي/السابق بتنقل بين الآيات)
                tag: _mediaItem(
                  surah: surah,
                  surahName: surahName,
                  ayah: item.ayah,
                ),
              ),
            )
            .toList(),
        initialIndex: startIndex,
      );
      player.play();
    } on Exception catch (e) {
      _fail(e);
    }
  }

  Future<void> togglePlayPause() async {
    if (player.playing) {
      await player.pause();
    } else {
      player.play();
    }
  }

  Future<void> seek(Duration position) async {
    await player.seek(position);
  }

  Future<void> stop() async {
    await player.stop();
    currentSurah = null;
    currentSurahName = null;
    currentAyah = null;
    isAyahMode = false;
    emit(QuranAudioStoppedState());
  }

  void _fail(Exception e) {
    currentSurah = null;
    currentAyah = null;
    emit(QuranAudioErrorState(error: e.toString()));
  }

  @override
  Future<void> close() {
    _playerStateSubscription?.cancel();
    _indexSubscription?.cancel();
    return super.close();
  }
}
