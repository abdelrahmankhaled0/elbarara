import 'dart:io';

import 'package:elbarara/core/services/audio_download_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/html_to_text.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/ayah_mutashabihat_response.dart';
import 'package:elbarara/feature/quran/data/models/ayah_words/response/ayah_words_response/ayah_words_response.dart';
import 'package:elbarara/feature/quran/data/models/juz/response/juz_response/juz_response.dart';
import 'package:elbarara/feature/quran/data/models/quran_search/response/quran_search_response/quran_search_response.dart';
import 'package:elbarara/feature/quran/data/models/reciters/response/reciters_response/reciter.dart';
import 'package:elbarara/feature/quran/data/models/surah_audio/response/surah_audio_response/surah_audio_response.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/surah_details_response.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surahs_response.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_data.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_response.dart';

class QuranRepo {
  final WebService webService;
  final UserSettingsService userSettingsService;

  final AudioDownloadService audioDownloadService;

  QuranRepo({
    required this.webService,
    required this.userSettingsService,
    required this.audioDownloadService,
  });

  // كاش في الذاكرة: فهرس السور والقرّاء مش بيتغيروا، فمش لازم نطلبهم كل مرة
  List<SurahInfo>? _surahsCache;
  List<Reciter>? _recitersCache;

  Future<SurahsResponse> getSurahs() async {
    final response = await webService.getSurahs();
    return response;
  }

  Future<List<SurahInfo>> getCachedSurahs() async {
    _surahsCache ??= (await webService.getSurahs()).data?.surahs ?? [];
    return _surahsCache!;
  }

  Future<List<Reciter>> getCachedReciters() async {
    _recitersCache ??= (await webService.getReciters()).data?.reciters ?? [];
    return _recitersCache!;
  }

  Future<SurahDetailsResponse> getSurahDetails(int surah) async {
    final response = await webService.getSurahDetails(number: surah);
    return response;
  }

  Future<JuzResponse> getJuz(int juz) async {
    final response = await webService.getJuz(number: juz);
    return response;
  }

  Future<SurahAudioResponse> getSurahAudio(int surah) async {
    final response = await webService.getSurahAudio(
      surah: surah,
      reciter: reciterId,
    );
    return response;
  }

  // ---------------- تحميل التلاوة للأوفلاين ----------------
  // كل التحميلات للقارئ المختار دلوقتي
  bool isSurahDownloaded(int surah) =>
      audioDownloadService.isDownloaded(reciterId, surah);

  double? surahDownloadProgress(int surah) =>
      audioDownloadService.progressOf(reciterId, surah);

  File? localSurahAudio(int surah) =>
      audioDownloadService.localFile(reciterId, surah);

  Future<void> downloadSurahAudio(int surah) async {
    final reciter = reciterId;
    final audio = await getSurahAudio(surah);
    final url = audio.data?.fullSurahAudio;
    if (url == null) throw Exception("No audio for surah $surah");
    await audioDownloadService.download(
      reciter: reciter,
      surah: surah,
      url: url,
    );
  }

  void cancelSurahDownload(int surah) =>
      audioDownloadService.cancel(reciterId, surah);

  Future<void> deleteSurahAudio(int surah) =>
      audioDownloadService.delete(reciterId, surah);

  Future<QuranSearchResponse> searchQuran(String query) async {
    final response = await webService.searchQuran(query: query);
    return response;
  }

  // ---------------- Settings ----------------
  int get reciterId => userSettingsService.reciterId;

  Future<void> setReciterId(int id) async {
    await userSettingsService.setReciterId(id);
  }

  ({int surah, int ayah})? get lastRead => userSettingsService.lastRead;

  Future<void> setLastRead(int surah, int ayah) async {
    await userSettingsService.setLastRead(surah, ayah);
  }

  ({int surah, int ayah})? get readingMark => userSettingsService.readingMark;

  Future<void> setReadingMark(int surah, int ayah) =>
      userSettingsService.setReadingMark(surah, ayah);

  Future<void> clearReadingMark() => userSettingsService.clearReadingMark();

  // التفاسير اللي بتيجي من quran.com (key عندنا → رقمها هناك)
  static const Map<String, int> quranComTafsirIds = {"saadi": 91};

  Future<TafsirResponse> getTafsir({
    required String tafsir,
    required int surah,
    required int ayah,
  }) async {
    final quranComId = quranComTafsirIds[tafsir];
    if (quranComId != null) {
      final data = await webService.getQuranComTafsir(
        id: quranComId,
        verseKey: "$surah:$ayah",
      );
      final text = data.tafsir?.text;
      if (text == null || text.trim().isEmpty) {
        throw Exception("No tafsir for $surah:$ayah");
      }
      return TafsirResponse(
        success: true,
        data: TafsirData(
          verseKey: "$surah:$ayah",
          tafsir: Tafsir(
            key: tafsir,
            language: "arabic",
            text: htmlToText(text),
          ),
        ),
      );
    }
    final response = await webService.getTafsir(
      tafsir: tafsir,
      surah: surah,
      ayah: ayah,
    );
    return response;
  }

  // آخر تفسير اختاره المستخدم بيفضل هو الافتراضي
  String? get preferredTafsir => userSettingsService.preferredTafsir;

  Future<void> setPreferredTafsir(String key) =>
      userSettingsService.setPreferredTafsir(key);

  Future<AyahWordsResponse> getAyahWords({
    required int surah,
    required int ayah,
  }) async {
    final response = await webService.getAyahWords(surah: surah, ayah: ayah);
    return response;
  }

  Future<AyahMutashabihatResponse> getAyahMutashabihat({
    required int surah,
    required int ayah,
  }) async {
    final response = await webService.getAyahMutashabihat(
      surah: surah,
      ayah: ayah,
    );
    return response;
  }
}
