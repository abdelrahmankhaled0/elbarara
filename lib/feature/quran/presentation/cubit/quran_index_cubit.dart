import 'package:elbarara/core/utils/arabic_normalizer.dart';
import 'package:elbarara/feature/quran/data/models/quran_search/response/quran_search_response/search_result.dart';
import 'package:elbarara/feature/quran/data/models/reciters/response/reciters_response/reciter.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_index_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع تاب القرآن (الفهرس)
class QuranIndexCubit extends Cubit<QuranIndexStates> {
  QuranIndexCubit({required this.quranRepo}) : super(QuranIndexInitialState());
  static QuranIndexCubit get(BuildContext context) => BlocProvider.of(context);

  final QuranRepo quranRepo;
  final searchController = TextEditingController();

  int currentTab = 0; // 0 = السور ، 1 = الأجزاء ، 2 = القرّاء

  List<SurahInfo> surahs = [];
  List<SurahInfo> filteredSurahs = [];
  List<Reciter>? reciters;
  int get selectedReciterId => quranRepo.reciterId;

  // null = لسه مبحثناش في الآيات
  List<SearchResult>? ayatResults;

  ({int surah, int ayah})? lastRead;
  // علامة "وقفت هنا" اللي المستخدم حطها بنفسه
  ({int surah, int ayah})? readingMark;

  String surahName(int number) =>
      surahs.where((s) => s.number == number).firstOrNull?.nameArabic ?? "";

  // ---------------- تحميل التلاوة ----------------
  bool isSurahDownloaded(int surah) => quranRepo.isSurahDownloaded(surah);
  double? surahDownloadProgress(int surah) =>
      quranRepo.surahDownloadProgress(surah);
  // بيتغير مع كل تقدّم في التحميل (عشان الزرار يتحدّث)
  Listenable get downloads => quranRepo.audioDownloadService;

  Future<void> downloadSurah(int surah) async {
    try {
      await quranRepo.downloadSurahAudio(surah);
    } on Exception catch (_) {
      emit(QuranIndexDownloadErrorState());
    }
  }

  void cancelSurahDownload(int surah) => quranRepo.cancelSurahDownload(surah);

  Future<void> deleteSurahAudio(int surah) => quranRepo.deleteSurahAudio(surah);

  void changeTab(int index) {
    currentTab = index;
    emit(QuranIndexChangeTabState());
  }

  Future<void> getSurahs() async {
    lastRead = quranRepo.lastRead;
    readingMark = quranRepo.readingMark;
    emit(QuranIndexGetSurahsLoadingState());
    try {
      surahs = await quranRepo.getCachedSurahs();
      filteredSurahs = surahs;
      emit(QuranIndexGetSurahsSuccessState());
    } on Exception catch (e) {
      emit(QuranIndexGetSurahsErrorState(error: e.toString()));
    }
  }

  Future<void> getReciters() async {
    try {
      reciters = await quranRepo.getCachedReciters();
      emit(QuranIndexGetRecitersSuccessState());
    } on Exception catch (e) {
      emit(QuranIndexGetRecitersErrorState(error: e.toString()));
    }
  }

  Future<void> selectReciter(int id) async {
    await quranRepo.setReciterId(id);
    emit(QuranIndexChangeReciterState());
  }

  void refreshLastRead() {
    lastRead = quranRepo.lastRead;
    readingMark = quranRepo.readingMark;
    emit(QuranIndexLastReadChangedState());
  }

  // ---------------- Search ----------------
  // فلترة السور بالاسم أو الرقم وانت بتكتب (من غير API)
  void search(String query) {
    final normalized = normalizeArabic(query);
    ayatResults = null;
    if (normalized.isEmpty) {
      filteredSurahs = surahs;
    } else {
      filteredSurahs = surahs.where((surah) {
        return normalizeArabic(surah.nameArabic ?? "").contains(normalized) ||
            (surah.nameEnglish ?? "").toLowerCase().contains(
              normalized.toLowerCase(),
            ) ||
            surah.number.toString() == normalized;
      }).toList();
    }
    emit(QuranIndexSearchState());
  }

  // البحث في نص الآيات (بيكلم الـ API)
  Future<void> searchAyat() async {
    final query = searchController.text.trim();
    if (query.isEmpty) return;
    emit(QuranIndexSearchAyatLoadingState());
    try {
      final response = await quranRepo.searchQuran(query);
      ayatResults = response.data?.results ?? [];
      emit(QuranIndexSearchAyatSuccessState());
    } on Exception catch (e) {
      emit(QuranIndexSearchAyatErrorState(error: e.toString()));
    }
  }

  void clearSearch() {
    searchController.clear();
    search("");
  }

  @override
  Future<void> close() {
    searchController.dispose();
    return super.close();
  }
}
