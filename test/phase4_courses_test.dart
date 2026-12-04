import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/courses/data/models/course.dart';
import 'package:elbarara/feature/courses/data/repo/courses_repo.dart';
import 'package:elbarara/feature/courses/presentation/screens/course_details_screen.dart';
import 'package:elbarara/feature/courses/presentation/screens/courses_screen.dart';
import 'package:elbarara/feature/courses/presentation/screens/scholar_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Dio وهمي: بيرجّع النص اللي نديهوله أو بيفشل (من غير نت حقيقي)
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.body);
  String? body;
  int calls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls++;
    if (body == null) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: "offline",
      );
    }
    return ResponseBody.fromString(body!, 200);
  }

  @override
  void close({bool force = false}) {}
}

String remoteJson({String title = "كورس من GitHub", int version = 1}) =>
    jsonEncode({
      "version": version,
      "categories": [
        {"id": "fiqh", "title": "الفقه"},
      ],
      "scholars": [
        {"id": "s1", "name": "شيخ تجريبي", "title": "مصر"},
      ],
      "courses": [
        {
          "id": "c1",
          "title": title,
          "scholarId": "s1",
          "category": "fiqh",
          "lessons": [
            {"title": "١", "url": "https://youtu.be/a"},
            {"title": "٢", "url": "https://youtu.be/b"},
            // لينك مش https بيتشال
            {"title": "٣", "url": "javascript:alert(1)"},
          ],
        },
        // كورس من غير دروس صالحة بيتشال
        {
          "id": "c2",
          "title": "فاضي",
          "lessons": [
            {"title": "x", "url": "http://insecure"},
          ],
        },
      ],
    });

void main() {
  final bundled = File(CoursesRepo.assetPath).readAsStringSync();

  Future<(CoursesRepo, _FakeAdapter)> createRepo({
    Map<String, Object> prefs = const {},
    String? remote,
  }) async {
    SharedPreferences.setMockInitialValues(prefs);
    final adapter = _FakeAdapter(remote);
    final repo = CoursesRepo(
      localStorageService: LocalStorageService(
        sharedPreferences: await SharedPreferences.getInstance(),
      ),
      dio: Dio()..httpClientAdapter = adapter,
    );
    return (repo, adapter);
  }

  test('bundled file and the GitHub copy are the same and valid', () async {
    expect(bundled, File("content/courses.json").readAsStringSync());
    final (repo, _) = await createRepo();
    expect(repo.loadFromJson(bundled), isTrue);
    expect(repo.courses, isNotEmpty);
    for (final course in repo.courses) {
      if (course.scholarId.isNotEmpty) {
        expect(
          repo.scholarById(course.scholarId),
          isNotNull,
          reason: course.id,
        );
      }
      expect(repo.categoryTitle(course.category), isNotEmpty);
    }
  });

  test('parsing drops invalid lessons and empty courses', () async {
    final (repo, _) = await createRepo();
    expect(repo.loadFromJson(remoteJson()), isTrue);
    expect(repo.courses.map((c) => c.id), ["c1"]);
    expect(repo.courses.single.lessons.length, 2);
    expect(safeUrl("http://x.com"), isNull);
    expect(safeUrl("https://x.com/a"), "https://x.com/a");
  });

  test('broken JSON keeps the old data', () async {
    final (repo, _) = await createRepo();
    repo.loadFromJson(remoteJson());
    expect(repo.loadFromJson("{not json"), isFalse);
    expect(repo.courses.single.id, "c1");
  });

  test('refresh saves the GitHub copy and load prefers it', () async {
    final (repo, adapter) = await createRepo(remote: remoteJson(version: 999));
    expect(await repo.refresh(), isTrue);
    expect(adapter.calls, 1);
    expect(repo.courses.single.title, "كورس من GitHub");

    final saved = repo.localStorageService.getString(CoursesRepo.cacheKey)!;
    final (second, _) = await createRepo(prefs: {CoursesRepo.cacheKey: saved});
    await second.load(_FileBundle(bundled));
    expect(second.courses.single.title, "كورس من GitHub");
  });

  test('a newer bundled file wins over an older GitHub copy', () async {
    final (repo, _) = await createRepo(
      prefs: {CoursesRepo.cacheKey: remoteJson(title: "قديم", version: 1)},
    );
    await repo.load(_FileBundle(remoteJson(title: "جديد", version: 2)));
    expect(repo.courses.single.title, "جديد");
  });

  test('offline: refresh fails quietly and the bundled copy stays', () async {
    final (repo, _) = await createRepo();
    await repo.load(_FileBundle(bundled));
    final before = repo.courses.length;
    expect(await repo.refresh(), isFalse);
    expect(repo.courses.length, before);
  });

  test('lesson progress and next lesson', () async {
    final (repo, _) = await createRepo();
    repo.loadFromJson(remoteJson());
    final course = repo.courses.single;
    expect(repo.nextLessonIndex(course), 0);
    await repo.setLessonDone("c1", 0, true);
    expect(repo.nextLessonIndex(course), 1);
    expect(repo.progressOf(course), 0.5);
    await repo.setLessonDone("c1", 1, true);
    expect(repo.nextLessonIndex(course), isNull);
    await repo.setLessonDone("c1", 0, false);
    expect(repo.doneLessons("c1"), {1});
  });

  group('widgets', () {
    late CoursesRepo repo;
    setUp(() async {
      (repo, _) = await createRepo();
      repo.loadFromJson(remoteJson());
      Injection.getIt
        ..allowReassignment = true
        ..registerSingleton<CoursesRepo>(repo);
    });

    Widget app(Widget child) => ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => MaterialApp(
        theme: AppTheme.lightMode,
        home: Directionality(textDirection: TextDirection.rtl, child: child),
      ),
    );

    void smallPhone(WidgetTester tester) {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }

    testWidgets('courses screen: courses and scholars tabs', (tester) async {
      smallPhone(tester);
      await tester.pumpWidget(app(const CoursesScreen()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text("كورس من GitHub"), findsOneWidget);
      await tester.tap(find.text("المشايخ"));
      await tester.pumpAndSettle();
      expect(find.text("شيخ تجريبي"), findsOneWidget);
    });

    testWidgets('course details: marking a lesson updates the button', (
      tester,
    ) async {
      smallPhone(tester);
      await tester.pumpWidget(app(const CourseDetailsScreen(courseId: "c1")));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text("ابدأ الكورس"), findsOneWidget);
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();
      expect(find.text("كمّل: الدرس ٢"), findsOneWidget);
    });

    testWidgets('scholar screen and missing ids', (tester) async {
      smallPhone(tester);
      await tester.pumpWidget(app(const ScholarScreen(scholarId: "s1")));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text("كورس من GitHub"), findsOneWidget);
      await tester.pumpWidget(app(const CourseDetailsScreen(courseId: "x")));
      await tester.pumpAndSettle();
      expect(find.text("الكورس ده مش موجود"), findsOneWidget);
    });
  });
}

class _FileBundle extends CachingAssetBundle {
  _FileBundle(this.content);
  final String content;
  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(utf8.encode(content));
  @override
  Future<String> loadString(String key, {bool cache = true}) async => content;
}
