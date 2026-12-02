import 'package:elbarara/core/utils/arabic_normalizer.dart';
import 'package:elbarara/feature/azkar/data/models/all_duas/response/all_duas_response/dua_category.dart';
import 'package:elbarara/feature/azkar/data/models/hadith_collections/response/hadith_collections_response/hadith_collection.dart';
import 'package:elbarara/feature/azkar/data/repo/azkar_repo.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_states.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/dua.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/hadith.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع تاب الأذكار (الأذكار والأدعية + مكتبة الأحاديث)
class AzkarCubit extends Cubit<AzkarStates> {
  AzkarCubit({required this.azkarRepo, this.pendingCategory})
    : super(AzkarInitialState()) {
    pendingCategory?.addListener(_openPendingCategory);
    _openPendingCategory();
  }
  static AzkarCubit get(BuildContext context) => BlocProvider.of(context);

  final AzkarRepo azkarRepo;
  // لما المستخدم يدوس على إشعار أذكار (أذكار الصباح مثلًا) بنفتح القسم بتاعه
  final ValueNotifier<String?>? pendingCategory;

  void _openPendingCategory() {
    final category = pendingCategory?.value;
    if (category == null) return;
    currentTab = 0;
    selectCategory(category.isEmpty ? null : category);
    // بنفضّيها بعد ما كل اللي سامعين يقروها
    Future.microtask(() => pendingCategory?.value = null);
  }

  @override
  Future<void> close() {
    pendingCategory?.removeListener(_openPendingCategory);
    return super.close();
  }

  int currentTab = 0; // 0 = الأذكار والأدعية ، 1 = الأحاديث

  void changeTab(int index) {
    currentTab = index;
    emit(AzkarChangeTabState());
    // مكتبة الأحاديث بتحمّل أول مرة التاب يتفتح بس
    if (index == 1 && collections == null) getCollections();
  }

  // ---------------- Duas ----------------
  List<Dua> duas = [];
  List<DuaCategory> categories = [];
  String? selectedCategory; // null = الكل
  String duaQuery = "";
  // عدّاد التسبيح لكل دعاء (id: العدد) — في الذاكرة بس
  final Map<int, int> counters = {};

  List<Dua> get filteredDuas {
    final normalized = normalizeArabic(duaQuery).toLowerCase();
    return duas.where((dua) {
      if (selectedCategory != null && dua.category != selectedCategory) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return normalizeArabic(dua.arabic ?? "").contains(normalized) ||
          (dua.title ?? "").toLowerCase().contains(normalized) ||
          (dua.translation ?? "").toLowerCase().contains(normalized);
    }).toList();
  }

  Future<void> getDuas() async {
    emit(AzkarGetDuasLoadingState());
    try {
      final response = await azkarRepo.getAllDuas();
      duas = response.data?.duas ?? [];
      categories = response.data?.categories ?? [];
      emit(AzkarGetDuasSuccessState());
    } on Exception catch (e) {
      emit(AzkarGetDuasErrorState(error: e.toString()));
    }
  }

  void selectCategory(String? category) {
    selectedCategory = category;
    emit(AzkarFilterDuasState());
  }

  void searchDuas(String query) {
    duaQuery = query;
    emit(AzkarFilterDuasState());
  }

  // كل ضغطة بتزوّد العداد لحد عدد التكرار المطلوب
  void incrementCounter(Dua dua) {
    final target = dua.repeat ?? 1;
    final current = counters[dua.id] ?? 0;
    if (current >= target) return;
    counters[dua.id ?? 0] = current + 1;
    // هزّة خفيفة، وأقوى لما يخلص
    current + 1 == target
        ? HapticFeedback.mediumImpact()
        : HapticFeedback.selectionClick();
    emit(AzkarCounterChangedState());
  }

  void resetCounter(Dua dua) {
    counters.remove(dua.id);
    emit(AzkarCounterChangedState());
  }

  // ---------------- Hadith ----------------
  List<HadithCollection>? collections;
  String selectedCollection = "bukhari";
  List<Hadith> hadiths = [];
  int hadithPage = 1;
  int hadithTotalPages = 1;
  // لو فيه بحث بنعرض نتايجه بدل الصفحات
  String hadithQuery = "";
  bool get hasMoreHadiths =>
      hadithQuery.isEmpty && hadithPage < hadithTotalPages;

  Future<void> getCollections() async {
    try {
      final response = await azkarRepo.getHadithCollections();
      collections = response.data?.collections ?? [];
      emit(AzkarGetCollectionsSuccessState());
      await getHadiths();
    } on Exception catch (e) {
      emit(AzkarGetCollectionsErrorState(error: e.toString()));
    }
  }

  Future<void> selectCollection(String key) async {
    selectedCollection = key;
    await getHadiths();
  }

  Future<void> getHadiths() async {
    emit(AzkarGetHadithsLoadingState());
    hadithPage = 1;
    hadiths = [];
    try {
      if (hadithQuery.isNotEmpty) {
        final response = await azkarRepo.searchHadith(
          query: hadithQuery,
          collection: selectedCollection,
        );
        hadiths = response.data?.hadiths ?? [];
      } else {
        final response = await azkarRepo.getHadithPage(
          collection: selectedCollection,
          page: hadithPage,
        );
        hadiths = response.data?.hadiths ?? [];
        hadithTotalPages = response.data?.totalPages ?? 1;
      }
      emit(AzkarGetHadithsSuccessState());
    } on Exception catch (e) {
      emit(AzkarGetHadithsErrorState(error: e.toString()));
    }
  }

  Future<void> loadMoreHadiths() async {
    if (!hasMoreHadiths || state is AzkarLoadMoreHadithsLoadingState) return;
    emit(AzkarLoadMoreHadithsLoadingState());
    try {
      final response = await azkarRepo.getHadithPage(
        collection: selectedCollection,
        page: hadithPage + 1,
      );
      hadithPage++;
      hadiths.addAll(response.data?.hadiths ?? []);
      emit(AzkarGetHadithsSuccessState());
    } on Exception catch (e) {
      emit(AzkarGetHadithsErrorState(error: e.toString()));
    }
  }

  Future<void> searchHadith(String query) async {
    hadithQuery = query.trim();
    await getHadiths();
  }
}
