import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';

// مشغّل صوت واحد للأبلكيشن كله (عشان التلاوة تكمّل وانت بتتنقل بين الشاشات)
// ومربوط بـ audio_service عشان:
// - التلاوة تكمّل والأبلكيشن في الخلفية أو الشاشة مقفولة
// - يظهر إشعار + تحكم من شاشة القفل: تشغيل/إيقاف، السورة اللي بعدها/قبلها،
//   تقديم/تأخير ١٠ ثواني، وشريط تقدّم تقدر تسحبه
class AudioPlayerService {
  late final QuranAudioHandler handler;

  AudioPlayer get player => handler.player;

  // لازم تتنده مرة واحدة في main قبل runApp
  Future<void> init() async {
    handler = await AudioService.init(
      builder: QuranAudioHandler.new,
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.elbarara.app.channel.audio',
        androidNotificationChannelName: 'تلاوة القرآن',
        androidNotificationChannelDescription: 'التحكم في التلاوة الشغالة',
        androidNotificationIcon: 'drawable/ic_notification',
        androidNotificationOngoing: true,
        androidStopForegroundOnPause: true,
        fastForwardInterval: Duration(seconds: 10),
        rewindInterval: Duration(seconds: 10),
      ),
    );
  }
}

// الوسيط بين الـ AudioPlayer والنظام (الإشعار، شاشة القفل، زراير السماعة)
// منطق "السورة اللي بعدها/قبلها" نفسه في QuranAudioCubit، والـ handler
// بيناديه من خلال الـ callbacks دي
class QuranAudioHandler extends BaseAudioHandler with SeekHandler {
  QuranAudioHandler() {
    player.playbackEventStream.listen((_) => _broadcastState());
    player.playingStream.listen((_) => _broadcastState());
    // مدة الملف بتتعرف بعد ما يحمّل؛ لازم تتحط في الـ MediaItem
    // عشان شريط التقدّم يظهر في الإشعار وشاشة القفل
    player.durationStream.listen((duration) {
      final item = mediaItem.value;
      if (item != null && duration != null && item.duration != duration) {
        mediaItem.add(item.copyWith(duration: duration));
      }
    });
  }

  final AudioPlayer player = AudioPlayer();

  Future<void> Function()? onSkipToNext;
  Future<void> Function()? onSkipToPrevious;
  Future<void> Function()? onStop;

  // بيتنده من الـ cubit كل ما الآية/السورة اللي بتتقري تتغير
  void setNowPlaying(MediaItem item) {
    mediaItem.add(item.copyWith(duration: player.duration));
  }

  void _broadcastState() {
    final playing = player.playing;
    playbackState.add(
      playbackState.value.copyWith(
        controls: [
          MediaControl.skipToPrevious,
          MediaControl.rewind,
          playing ? MediaControl.pause : MediaControl.play,
          MediaControl.fastForward,
          MediaControl.skipToNext,
          MediaControl.stop,
        ],
        // في الإشعار المصغّر: السابقة - تشغيل/إيقاف - التالية
        androidCompactActionIndices: const [0, 2, 4],
        systemActions: const {
          MediaAction.seek,
          MediaAction.seekForward,
          MediaAction.seekBackward,
          MediaAction.skipToNext,
          MediaAction.skipToPrevious,
        },
        processingState: switch (player.processingState) {
          ProcessingState.idle => AudioProcessingState.idle,
          ProcessingState.loading => AudioProcessingState.loading,
          ProcessingState.buffering => AudioProcessingState.buffering,
          ProcessingState.ready => AudioProcessingState.ready,
          ProcessingState.completed => AudioProcessingState.completed,
        },
        playing: playing,
        updatePosition: player.position,
        bufferedPosition: player.bufferedPosition,
        speed: player.speed,
      ),
    );
  }

  @override
  Future<void> play() => player.play();

  @override
  Future<void> pause() => player.pause();

  @override
  Future<void> seek(Duration position) => player.seek(position);

  @override
  Future<void> skipToNext() async => onSkipToNext?.call();

  @override
  Future<void> skipToPrevious() async => onSkipToPrevious?.call();

  @override
  Future<void> stop() async {
    if (onStop != null) {
      await onStop!();
    } else {
      await stopPlayback();
    }
  }

  // بتقفل الصوت والإشعار (من غير ما تنده onStop تاني)
  Future<void> stopPlayback() async {
    await player.stop();
    playbackState.add(
      playbackState.value.copyWith(
        processingState: AudioProcessingState.idle,
        playing: false,
      ),
    );
    await super.stop();
  }

  // المستخدم قفل الأبلكيشن من الـ recent apps: لو التلاوة واقفة نقفل الإشعار
  @override
  Future<void> onTaskRemoved() async {
    if (!player.playing) await stop();
  }
}
