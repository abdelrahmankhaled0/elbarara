import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

// تحميل ملفات التلاوة (السورة كاملة) على الموبايل عشان تشتغل من غير نت
// كل قارئ ليه فولدر: quran_audio/r{reciterId}/{surah}.mp3
// ChangeNotifier عشان زرار التحميل يتحدّث مع التقدّم
class AudioDownloadService extends ChangeNotifier {
  final Dio _dio = Dio();

  Directory? _root;
  // "reciter:surah" للملفات اللي خلصت
  final Set<String> _downloaded = {};
  // "reciter:surah" → نسبة التحميل (0..1)
  final Map<String, double> _progress = {};
  final Map<String, CancelToken> _cancelTokens = {};

  bool get isSupported => !kIsWeb;

  String _key(int reciter, int surah) => "$reciter:$surah";

  Future<void> init() async {
    if (!isSupported) return;
    try {
      final base = await getApplicationDocumentsDirectory();
      _root = Directory("${base.path}/quran_audio");
      await _root!.create(recursive: true);
      await for (final entity in _root!.list(recursive: true)) {
        if (entity is! File || !entity.path.endsWith(".mp3")) continue;
        final parts = entity.uri.pathSegments;
        final reciter = int.tryParse(parts[parts.length - 2].substring(1));
        final surah = int.tryParse(parts.last.replaceAll(".mp3", ""));
        if (reciter != null && surah != null) {
          _downloaded.add(_key(reciter, surah));
        }
      }
    } on Exception catch (_) {
      _root = null;
    }
  }

  File? _file(int reciter, int surah) => _root == null
      ? null
      : File(
          "${_root!.path}/r$reciter/${surah.toString().padLeft(3, '0')}.mp3",
        );

  bool isDownloaded(int reciter, int surah) =>
      _downloaded.contains(_key(reciter, surah));

  // null = مش بيتحمّل دلوقتي
  double? progressOf(int reciter, int surah) => _progress[_key(reciter, surah)];

  File? localFile(int reciter, int surah) =>
      isDownloaded(reciter, surah) ? _file(reciter, surah) : null;

  // بيرمي Exception لو التحميل فشل (مش لو اتلغى)
  Future<void> download({
    required int reciter,
    required int surah,
    required String url,
  }) async {
    final key = _key(reciter, surah);
    final file = _file(reciter, surah);
    if (file == null || _progress.containsKey(key)) return;
    final temp = File("${file.path}.part");
    final cancelToken = CancelToken();
    _cancelTokens[key] = cancelToken;
    _progress[key] = 0;
    notifyListeners();
    try {
      await file.parent.create(recursive: true);
      await _dio.download(
        url,
        temp.path,
        cancelToken: cancelToken,
        onReceiveProgress: (received, total) {
          if (total <= 0) return;
          _progress[key] = received / total;
          notifyListeners();
        },
      );
      await temp.rename(file.path);
      _downloaded.add(key);
    } on DioException catch (e) {
      if (await temp.exists()) await temp.delete();
      if (!CancelToken.isCancel(e)) rethrow;
    } finally {
      _progress.remove(key);
      _cancelTokens.remove(key);
      notifyListeners();
    }
  }

  void cancel(int reciter, int surah) {
    _cancelTokens[_key(reciter, surah)]?.cancel();
  }

  Future<void> delete(int reciter, int surah) async {
    final file = _file(reciter, surah);
    if (file != null && await file.exists()) await file.delete();
    _downloaded.remove(_key(reciter, surah));
    notifyListeners();
  }

  Future<void> deleteAll() async {
    for (final token in _cancelTokens.values) {
      token.cancel();
    }
    if (_root != null && await _root!.exists()) {
      await _root!.delete(recursive: true);
      await _root!.create(recursive: true);
    }
    _downloaded.clear();
    notifyListeners();
  }

  // كل التحميلات مع حجمها (لصفحة التخزين)
  Future<List<({int reciter, int surah, int bytes})>> list() async {
    final result = <({int reciter, int surah, int bytes})>[];
    for (final key in _downloaded) {
      final parts = key.split(":");
      final reciter = int.parse(parts[0]);
      final surah = int.parse(parts[1]);
      final file = _file(reciter, surah);
      if (file == null || !await file.exists()) continue;
      result.add((reciter: reciter, surah: surah, bytes: await file.length()));
    }
    result.sort(
      (a, b) => a.reciter != b.reciter
          ? a.reciter.compareTo(b.reciter)
          : a.surah.compareTo(b.surah),
    );
    return result;
  }
}
