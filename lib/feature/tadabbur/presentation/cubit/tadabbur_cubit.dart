import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/tadabbur/presentation/cubit/tadabbur_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع شاشة "تدبراتي"
class TadabburCubit extends Cubit<TadabburStates> {
  TadabburCubit({required this.tadabburRepo, required this.quranRepo})
    : super(TadabburInitialState());
  static TadabburCubit get(BuildContext context) => BlocProvider.of(context);

  final TadabburRepo tadabburRepo;
  final QuranRepo quranRepo;

  List<AyahMark> _marks = [];
  List<String> tags = [];
  // null = كل الآيات
  String? selectedTag;

  List<AyahMark> get marks => selectedTag == null
      ? _marks
      : _marks.where((mark) => mark.tags.contains(selectedTag)).toList();

  int countOf(String tag) =>
      _marks.where((mark) => mark.tags.contains(tag)).length;

  int get totalCount => _marks.length;

  void load() {
    _marks = tadabburRepo.getMarks();
    tags = tadabburRepo.getTags();
    if (selectedTag != null && !tags.contains(selectedTag)) selectedTag = null;
    emit(TadabburLoadedState());
    _fillMissingSurahNames();
  }

  void selectTag(String? tag) {
    selectedTag = tag;
    emit(TadabburLoadedState());
  }

  Future<void> removeMark(AyahMark mark) async {
    await tadabburRepo.removeMark(mark.surah, mark.ayah);
    load();
  }

  Future<void> renameTag(String oldName, String newName) async {
    await tadabburRepo.renameTag(oldName, newName);
    if (selectedTag == oldName) selectedTag = newName.trim();
    load();
  }

  Future<void> deleteTag(String name) async {
    await tadabburRepo.deleteTag(name);
    if (selectedTag == name) selectedTag = null;
    load();
  }

  // الآيات المحفوظة من النسخة القديمة مكانش معاها اسم السورة
  Future<void> _fillMissingSurahNames() async {
    final missing = _marks.where((mark) => mark.surahName.isEmpty).toList();
    if (missing.isEmpty) return;
    try {
      final surahs = await quranRepo.getCachedSurahs();
      for (final mark in missing) {
        final name = surahs
            .where((surah) => surah.number == mark.surah)
            .firstOrNull
            ?.nameArabic;
        if (name != null) {
          await tadabburRepo.saveMark(mark.copyWith(surahName: name));
        }
      }
      if (isClosed) return;
      _marks = tadabburRepo.getMarks();
      emit(TadabburLoadedState());
    } on Exception catch (_) {
      // من غير نت: بنعرض رقم السورة بدل اسمها
    }
  }
}
