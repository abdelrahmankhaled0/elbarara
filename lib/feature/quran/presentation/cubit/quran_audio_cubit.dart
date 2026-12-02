import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:elbarara/core/services/audio_player_service.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع تشغيل التلاوة، متوفر في الأبلكيشن كله (معمول في main.dart)
class QuranAudioCubit extends Cubit<QuranAudioStates> {
  QuranAudioCubit({
    required this.quranRepo,
    required this.audioPlayerService,
    required this.notificationService,
  }) : super(QuranAudioInitialState()) {
    _playerStateSubscription = player.playerStateStream.listen(
      _onPlayerStateChanged,
    );
    _indexSubscription = player.currentIndexStream.listen(_onIndexChanged);
    // أزرار الإشعار وشاشة القفل والسماعة بتنده على الدوال دي
    handler
      ..onSkipToNext = skipToNextSurah
      ..onSkipToPrevious = skipToPreviousSurah
      ..onStop = stop;
  }
  static QuranAudioCubit get(BuildContext context) => BlocProvider.of(context);

  static const int lastSurah = 114;

  final QuranRepo quranRepo;
  final AudioPlayerService audioPlayerService;
  final NotificationService notificationService;
  QuranAudioHandler get handler => audioPlayerService.handler;
  AudioPlayer get player => audioPlayerService.player;

  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<int?>? _indexSubscription;

  int? currentSurah;
  String? currentSurahName;
  String? reciterName;
  // في وضع "آية آية" بنعرف بنقرا أنهي آية دلوقتي
  bool isAyahMode = false;
  // تشغيل آية واحدة بس (من تفاصيل الآية): مش بنكمّل للسورة اللي بعدها
  bool _isSingleAyah = false;
  List<int> _playlistAyahs = [];
  int? currentAyah;
  // عشان حدث "خلصت" ميتنفذش مرتين ورا بعض
  bool _isAdvancing = false;
  bool _askedForNotificationPermission = false;

  bool get isActive => currentSurah != null;
  bool get isPlaying => player.playing;
  bool get hasNextSurah => (currentSurah ?? lastSurah) < lastSurah;
  bool get hasPreviousSurah => (currentSurah ?? 1) > 1;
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
      _onCompleted();
    } else if (playerState.playing &&
        playerState.processingState == ProcessingState.ready) {
      emit(QuranAudioPlayingState());
    } else if (!playerState.playing) {
      emit(QuranAudioPausedState());
    }
  }

  // السورة خلصت: نشغّل اللي بعدها تلقائي
  Future<void> _onCompleted() async {
    if (_isAdvancing) return;
    if (!_isSingleAyah && hasNextSurah) {
      await skipToNextSurah();
      return;
    }
    // آخر سورة في المصحف أو آية واحدة: نرجع للأول ونقف
    await player.pause();
    await player.seek(Duration.zero, index: 0);
    currentAyah = null;
    emit(QuranAudioPausedState());
  }

  void _onIndexChanged(int? index) {
    if (!isAyahMode || index == null || index >= _playlistAyahs.length) return;
    currentAyah = _playlistAyahs[index];
    handler.setNowPlaying(
      _mediaItem(
        surah: currentSurah!,
        surahName: currentSurahName ?? "",
        ayah: currentAyah,
      ),
    );
    emit(QuranAudioAyahChangedState());
  }

  Future<void> _prepare(int surah, String surahName) async {
    _askForNotificationPermission();
    emit(QuranAudioLoadingState());
    currentSurah = surah;
    currentSurahName = surahName;
    try {
      final reciters = await quranRepo.getCachedReciters();
      reciterName = reciters
          .where((reciter) => reciter.id == quranRepo.reciterId)
          .firstOrNull
          ?.nameArabic;
    } on Exception catch (_) {
      // من غير نت ومفيش قرّاء محفوظين: نكمّل من غير اسم القارئ
    }
  }

  // من Android 13 لازم إذن الإشعارات عشان أزرار التحكم تظهر برّه الأبلكيشن
  // بنطلبه مرة واحدة بس في كل فتحة للأبلكيشن (ومن غير ما نأخّر التشغيل)
  void _askForNotificationPermission() {
    if (_askedForNotificationPermission) return;
    _askedForNotificationPermission = true;
    notificationService.requestPermissions().ignore();
  }

  Future<void> _playFullSurah(int surah, String surahName) async {
    isAyahMode = false;
    currentAyah = null;
    final item = _mediaItem(surah: surah, surahName: surahName);
    // لو السورة متحمّلة بنشغّلها من الموبايل (من غير نت)
    final local = quranRepo.localSurahAudio(surah);
    if (local != null) {
      await player.setAudioSource(AudioSource.file(local.path, tag: item));
    } else {
      final audio = await quranRepo.getSurahAudio(surah);
      await player.setAudioSource(
        AudioSource.uri(Uri.parse(audio.data!.fullSurahAudio!), tag: item),
      );
    }
    handler.setNowPlaying(item);
    player.play();
  }

  // تشغيل السورة كلها كملف واحد (من الفهرس)
  Future<void> playSurah(int surah, String surahName) async {
    // لو نفس السورة شغالة، الزرار بيعمل pause/play
    if (currentSurah == surah && !isAyahMode) return togglePlayPause();
    try {
      _isSingleAyah = false;
      await _prepare(surah, surahName);
      await _playFullSurah(surah, surahName);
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
      _isSingleAyah = onlyOneAyah;
      await _prepare(surah, surahName);
      final audio = await quranRepo.getSurahAudio(surah);
      var ayahs = audio.data?.ayahByAyah ?? [];
      if (ayahs.isEmpty) {
        // بعض القرّاء مفيش لهم ملفات آية آية، فنشغّل السورة كلها
        await _playFullSurah(surah, surahName);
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
      _onIndexChanged(startIndex);
      player.play();
    } on Exception catch (e) {
      // آية آية محتاجة نت؛ لو السورة متحمّلة نشغّلها كاملة من الموبايل
      if (!onlyOneAyah && quranRepo.localSurahAudio(surah) != null) {
        try {
          await _playFullSurah(surah, surahName);
          return;
        } on Exception catch (_) {}
      }
      _fail(e);
    }
  }

  // ---------------- السورة اللي بعدها / قبلها ----------------
  // بتشتغل بنفس الطريقة (سورة كاملة أو آية آية) اللي كانت شغالة
  Future<void> skipToNextSurah() => _skipBy(1);

  Future<void> skipToPreviousSurah() async {
    // زي أي مشغّل: لو عدّى أكتر من ٥ ثواني، "السابق" بيرجّع لأول السورة
    if (!isAyahMode && player.position > const Duration(seconds: 5)) {
      await player.seek(Duration.zero);
      return;
    }
    await _skipBy(-1);
  }

  Future<void> _skipBy(int step) async {
    final surah = currentSurah;
    if (surah == null || _isAdvancing) return;
    final target = surah + step;
    if (target < 1 || target > lastSurah) return;
    _isAdvancing = true;
    try {
      final name = await _surahName(target);
      if (isAyahMode) {
        await playAyahs(target, name);
      } else {
        _isSingleAyah = false;
        await _prepare(target, name);
        await _playFullSurah(target, name);
      }
    } on Exception catch (e) {
      _fail(e);
    } finally {
      _isAdvancing = false;
    }
  }

  Future<String> _surahName(int surah) async {
    try {
      final surahs = await quranRepo.getCachedSurahs();
      return surahs
              .where((item) => item.number == surah)
              .firstOrNull
              ?.nameArabic ??
          "";
    } on Exception catch (_) {
      return "";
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
    await handler.stopPlayback();
    currentSurah = null;
    currentSurahName = null;
    currentAyah = null;
    isAyahMode = false;
    _isSingleAyah = false;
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
    handler
      ..onSkipToNext = null
      ..onSkipToPrevious = null
      ..onStop = null;
    return super.close();
  }
}
