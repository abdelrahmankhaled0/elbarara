import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/feature/courses/data/models/course.dart';
import 'package:flutter/services.dart';

// المشايخ والكورسات: ملف JSON على GitHub (مجاني، من غير سيرفر)
// - أول مرة بنقرا النسخة اللي جوّه الأبلكيشن (بتشتغل من غير نت)
// - وبعدها بنجيب آخر نسخة من GitHub ونحفظها، فأي تعديل في الملف على main
//   بيوصل للناس من غير ما نطلّع نسخة جديدة من الأبلكيشن
class CoursesRepo {
  CoursesRepo({required this.localStorageService, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 20),
              responseType: ResponseType.plain,
            ),
          );

  final LocalStorageService localStorageService;
  final Dio _dio;

  static const String assetPath = "assets/data/courses.json";
  static const String remoteUrl =
      "https://raw.githubusercontent.com/abdelrahmankhaled0/elbarara/main/content/courses.json";
  static const String cacheKey = "courses_json";
  static const String _progressPrefix = "course_done_";

  List<CourseCategory> categories = [];
  List<Scholar> scholars = [];
  List<Course> courses = [];

  // الأحدث (برقم version) بين النسخة المحفوظة من GitHub واللي جوّه الأبلكيشن
  Future<void> load([AssetBundle? bundle]) async {
    String? bundled;
    try {
      bundled = await (bundle ?? rootBundle).loadString(assetPath);
    } catch (_) {}
    final cached = localStorageService.getString(cacheKey);
    final useCached =
        cached != null &&
        (bundled == null || versionOf(cached) >= versionOf(bundled));
    if (useCached && loadFromJson(cached)) return;
    if (bundled != null) loadFromJson(bundled);
  }

  static int versionOf(String raw) {
    try {
      final json = jsonDecode(raw);
      return json is Map && json["version"] is int ? json["version"] : 0;
    } catch (_) {
      return 0;
    }
  }

  // بترجع true لو جات نسخة جديدة سليمة
  Future<bool> refresh() async {
    try {
      final response = await _dio.get<String>(remoteUrl);
      final raw = response.data;
      if (raw == null || !loadFromJson(raw)) return false;
      await localStorageService.setString(cacheKey, raw);
      return true;
    } catch (_) {
      return false;
    }
  }

  // لو الملف بايظ بنسيب البيانات القديمة زي ما هي
  bool loadFromJson(String raw) {
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return false;
      final newCourses = [
        for (final item in json["courses"] as List? ?? const [])
          ?Course.tryParse(item),
      ];
      final newScholars = [
        for (final item in json["scholars"] as List? ?? const [])
          ?Scholar.tryParse(item),
      ];
      final newCategories = [
        for (final item in json["categories"] as List? ?? const [])
          ?CourseCategory.tryParse(item),
      ];
      courses = newCourses;
      scholars = newScholars;
      categories = newCategories;
      return true;
    } catch (_) {
      return false;
    }
  }

  Course? courseById(String id) =>
      courses.where((course) => course.id == id).firstOrNull;

  Scholar? scholarById(String id) =>
      scholars.where((scholar) => scholar.id == id).firstOrNull;

  String categoryTitle(String id) =>
      categories.where((c) => c.id == id).firstOrNull?.title ?? "";

  List<Course> coursesOf({String? scholarId, String? category}) => courses
      .where(
        (course) =>
            (scholarId == null || course.scholarId == scholarId) &&
            (category == null || course.category == category),
      )
      .toList();

  // التقدّم: أرقام الدروس اللي خلصت (بنحفظ بالرقم عشان العناوين ممكن تتعدل)
  Set<int> doneLessons(String courseId) => localStorageService
      .getStringList("$_progressPrefix$courseId")
      .map(int.tryParse)
      .whereType<int>()
      .toSet();

  Future<void> setLessonDone(String courseId, int index, bool done) async {
    final current = doneLessons(courseId);
    done ? current.add(index) : current.remove(index);
    await localStorageService.setStringList("$_progressPrefix$courseId", [
      for (final i in current.toList()..sort()) "$i",
    ]);
  }

  // الدرس اللي عليه الدور: أول درس لسه ما خلصش
  int? nextLessonIndex(Course course) {
    final done = doneLessons(course.id);
    for (var i = 0; i < course.lessons.length; i++) {
      if (!done.contains(i)) return i;
    }
    return null;
  }

  double progressOf(Course course) {
    final done = doneLessons(course.id)
        .where((i) => i < course.lessons.length)
        .length;
    return done / course.lessons.length;
  }
}
