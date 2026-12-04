import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<TadabburRepo> createRepo([
    Map<String, Object> values = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(values);
    final prefs = await SharedPreferences.getInstance();
    final repo = TadabburRepo(
      localStorageService: LocalStorageService(sharedPreferences: prefs),
    );
    // الترحيل من النسخة القديمة async
    await Future<void>.delayed(Duration.zero);
    return repo;
  }

  AyahMark mark(int surah, int ayah, List<String> tags) => AyahMark(
    surah: surah,
    ayah: ayah,
    surahName: "البقرة",
    text: "نص",
    tags: tags,
    note: "",
    createdAt: DateTime(2026),
  );

  test('save, edit in place and remove a mark', () async {
    final repo = await createRepo();
    await repo.saveMark(mark(2, 255, ["رحمة"]));
    await repo.saveMark(mark(2, 286, ["دعاء"]));
    expect(repo.getMarks().map((m) => m.key), ["2:286", "2:255"]);

    await repo.saveMark(mark(2, 255, ["رحمة", "مخصص"]).copyWith(note: "تدبر"));
    final marks = repo.getMarks();
    expect(marks.map((m) => m.key), ["2:286", "2:255"]);
    expect(marks.last.note, "تدبر");
    // التاج الجديد اتضاف للقايمة
    expect(repo.getTags(), contains("مخصص"));

    await repo.removeMark(2, 286);
    expect(repo.isMarked(2, 286), isFalse);
    expect(repo.isMarked(2, 255), isTrue);
  });

  test('rename and delete tags update the marks', () async {
    final repo = await createRepo();
    await repo.saveMark(mark(1, 5, ["توكل", "دعاء"]));

    await repo.renameTag("توكل", "الاستعانة");
    expect(repo.getTags(), contains("الاستعانة"));
    expect(repo.getTags(), isNot(contains("توكل")));
    expect(repo.markOf(1, 5)!.tags, ["الاستعانة", "دعاء"]);

    await repo.deleteTag("دعاء");
    expect(repo.getTags(), isNot(contains("دعاء")));
    // الآية نفسها بتفضل
    expect(repo.markOf(1, 5)!.tags, ["الاستعانة"]);
  });

  test('old bookmarks are moved into marks', () async {
    final repo = await createRepo({
      AppConstants.bookmarksKey: ["2:255", "36:58"],
    });
    expect(repo.isMarked(2, 255), isTrue);
    expect(repo.isMarked(36, 58), isTrue);
    expect(repo.markOf(2, 255)!.tags, [TadabburRepo.savedTag]);
    expect(repo.getTags(), contains(TadabburRepo.savedTag));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList(AppConstants.bookmarksKey), isNull);
  });
}
