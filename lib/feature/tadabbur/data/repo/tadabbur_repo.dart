import 'dart:convert';

import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';

// كل علامات التدبر محفوظة على الموبايل في SharedPreferences
class TadabburRepo {
  TadabburRepo({required this.localStorageService}) {
    _migrateOldBookmarks();
  }

  final LocalStorageService localStorageService;

  // تاجز بنقترحها أول مرة، والمستخدم يقدر يزوّد عليها أو يمسحها
  static const List<String> defaultTags = [
    "رحمة",
    "صبر",
    "توكل",
    "شكر",
    "دعاء",
    "توبة",
    "الآخرة",
  ];

  // التاج اللي بتتحط عليه الآيات المحفوظة من النسخة القديمة
  static const String savedTag = "محفوظات";

  List<AyahMark> getMarks() {
    final raw = localStorageService.getString(AppConstants.ayahMarksKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((item) => AyahMark.fromJson(Map<String, dynamic>.from(item)))
          .toList();
    } on FormatException catch (_) {
      return [];
    }
  }

  Future<void> _saveMarks(List<AyahMark> marks) async {
    await localStorageService.setString(
      AppConstants.ayahMarksKey,
      jsonEncode(marks.map((mark) => mark.toJson()).toList()),
    );
  }

  AyahMark? markOf(int surah, int ayah) => getMarks()
      .where((mark) => mark.surah == surah && mark.ayah == ayah)
      .firstOrNull;

  bool isMarked(int surah, int ayah) => markOf(surah, ayah) != null;

  // بتضيف العلامة أو تعدّلها لو الآية متعلّمة قبل كده
  Future<void> saveMark(AyahMark mark) async {
    final marks = getMarks();
    final index = marks.indexWhere((item) => item.key == mark.key);
    // التعديل بيفضل في مكانه، والجديد بيتحط الأول
    if (index == -1) {
      marks.insert(0, mark);
    } else {
      marks[index] = mark;
    }
    await _saveMarks(marks);
    // أي تاج جديد بيتضاف لقايمة التاجز
    final tags = getTags();
    final newTags = mark.tags.where((tag) => !tags.contains(tag));
    if (newTags.isNotEmpty) await _saveTags([...tags, ...newTags]);
  }

  Future<void> removeMark(int surah, int ayah) async {
    final marks = getMarks()
      ..removeWhere((mark) => mark.surah == surah && mark.ayah == ayah);
    await _saveMarks(marks);
  }

  // ---------------- التاجز ----------------
  List<String> getTags() {
    final saved = localStorageService.getString(AppConstants.tadabburTagsKey);
    if (saved == null) return [...defaultTags];
    try {
      return (jsonDecode(saved) as List).cast<String>();
    } on FormatException catch (_) {
      return [...defaultTags];
    }
  }

  Future<void> _saveTags(List<String> tags) async {
    await localStorageService.setString(
      AppConstants.tadabburTagsKey,
      jsonEncode(tags),
    );
  }

  // بترجع false لو التاج فاضي أو موجود قبل كده
  Future<bool> addTag(String tag) async {
    final name = tag.trim();
    final tags = getTags();
    if (name.isEmpty || tags.contains(name)) return false;
    await _saveTags([...tags, name]);
    return true;
  }

  Future<void> renameTag(String oldName, String newName) async {
    final name = newName.trim();
    if (name.isEmpty || name == oldName) return;
    final tags = getTags();
    await _saveTags(
      tags.contains(name)
          ? tags.where((tag) => tag != oldName).toList()
          : tags.map((tag) => tag == oldName ? name : tag).toList(),
    );
    final marks = getMarks()
        .map(
          (mark) => mark.copyWith(
            tags: {for (final tag in mark.tags) tag == oldName ? name : tag}
                .toList(),
          ),
        )
        .toList();
    await _saveMarks(marks);
  }

  // مسح التاج بيشيله من الآيات بس، الآيات نفسها بتفضل
  Future<void> deleteTag(String name) async {
    await _saveTags(getTags().where((tag) => tag != name).toList());
    final marks = getMarks()
        .map(
          (mark) => mark.copyWith(
            tags: mark.tags.where((tag) => tag != name).toList(),
          ),
        )
        .toList();
    await _saveMarks(marks);
  }

  // النسخة القديمة كانت بتحفظ "surah:ayah" بس من كارت آية اليوم
  void _migrateOldBookmarks() {
    final old = localStorageService.getStringList(AppConstants.bookmarksKey);
    if (old.isEmpty) return;
    final marks = getMarks();
    for (final key in old) {
      final parts = key.split(":");
      final surah = int.tryParse(parts.first);
      final ayah = int.tryParse(parts.length > 1 ? parts[1] : "");
      if (surah == null || ayah == null) continue;
      if (marks.any((mark) => mark.surah == surah && mark.ayah == ayah)) {
        continue;
      }
      marks.add(
        AyahMark(
          surah: surah,
          ayah: ayah,
          surahName: "",
          text: "",
          tags: const [savedTag],
          note: "",
          createdAt: DateTime.now(),
        ),
      );
    }
    _saveMarks(marks).then((_) async {
      final tags = getTags();
      if (!tags.contains(savedTag)) await _saveTags([...tags, savedTag]);
      await localStorageService.remove(AppConstants.bookmarksKey);
    });
  }
}
