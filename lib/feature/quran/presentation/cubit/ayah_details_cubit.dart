import 'package:dio/dio.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/similar_verse.dart';
import 'package:elbarara/feature/quran/data/models/ayah_words/response/ayah_words_response/word.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/ayah_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع الـ Bottom Sheet اللي فيه تفسير الآية ومعاني كلماتها والمتشابهات
class AyahDetailsCubit extends Cubit<AyahDetailsStates> {
  AyahDetailsCubit({
    required this.quranRepo,
    required this.surah,
    required this.ayah,
  }) : super(AyahDetailsInitialState());
  static AyahDetailsCubit get(BuildContext context) => BlocProvider.of(context);

  final QuranRepo quranRepo;
  final int surah;
  final int ayah;

  // التفاسير العربي المتاحة في الـ API (key: الاسم)
  static const Map<String, String> tafsirSources = {
    "muyassar": "التفسير الميسر",
    "saadi": "تفسير السعدي",
    "ibn_kathir_ar": "تفسير ابن كثير",
  };

  int currentTab = 0;
  late String selectedTafsirKey =
      tafsirSources.containsKey(quranRepo.preferredTafsir)
      ? quranRepo.preferredTafsir!
      : "muyassar";
  Tafsir? tafsir;
  List<Word>? words;
  int selectedWordIndex = 0;
  List<SimilarVerse>? similarVerses;

  void changeTab(int index) {
    currentTab = index;
    emit(AyahDetailsChangeTabState());
    // بنحمّل داتا التاب أول مرة يتفتح بس
    if (index == 1 && words == null) getWords();
    if (index == 2 && similarVerses == null) getMutashabihat();
  }

  void selectWord(int index) {
    selectedWordIndex = index;
    emit(AyahDetailsSelectWordState());
  }

  Future<void> getTafsir([String? tafsirKey]) async {
    if (tafsirKey != null && tafsirKey != selectedTafsirKey) {
      selectedTafsirKey = tafsirKey;
      quranRepo.setPreferredTafsir(tafsirKey);
    }
    emit(AyahDetailsGetTafsirLoadingState());
    try {
      final response = await quranRepo.getTafsir(
        tafsir: selectedTafsirKey,
        surah: surah,
        ayah: ayah,
      );
      tafsir = response.data?.tafsir;
      emit(AyahDetailsGetTafsirSuccessState());
    } on Exception catch (e) {
      emit(AyahDetailsGetTafsirErrorState(error: e.toString()));
    }
  }

  Future<void> getWords() async {
    emit(AyahDetailsGetWordsLoadingState());
    try {
      final response = await quranRepo.getAyahWords(surah: surah, ayah: ayah);
      words = response.data?.words ?? [];
      emit(AyahDetailsGetWordsSuccessState());
    } on Exception catch (e) {
      emit(AyahDetailsGetWordsErrorState(error: e.toString()));
    }
  }

  Future<void> getMutashabihat() async {
    emit(AyahDetailsGetMutashabihatLoadingState());
    try {
      final response = await quranRepo.getAyahMutashabihat(
        surah: surah,
        ayah: ayah,
      );
      similarVerses = response.data?.similarVerses ?? [];
      emit(AyahDetailsGetMutashabihatSuccessState());
    } on DioException catch (e) {
      // الـ API بترجع 404 لو الآية ملهاش متشابهات، ودي مش مشكلة
      if (e.response?.statusCode == 404) {
        similarVerses = [];
        emit(AyahDetailsGetMutashabihatSuccessState());
      } else {
        emit(AyahDetailsGetMutashabihatErrorState(error: e.toString()));
      }
    } on Exception catch (e) {
      emit(AyahDetailsGetMutashabihatErrorState(error: e.toString()));
    }
  }
}
