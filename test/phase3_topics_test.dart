import 'dart:io';

import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/arabic_normalize.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:elbarara/feature/topics/presentation/screens/topic_details_screen.dart';
import 'package:elbarara/feature/topics/presentation/screens/topics_screen.dart';
import 'package:elbarara/feature/topics/presentation/widgets/tadabbur_tab.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final repo = TopicsRepo()
    ..loadFromJson(File(TopicsRepo.assetPath).readAsStringSync());

  group('topics data', () {
    test('17 topics, each with ayat that have text', () {
      expect(repo.topics.length, 17);
      final ids = <String>{};
      for (final topic in repo.topics) {
        expect(ids.add(topic.id), isTrue, reason: "duplicate ${topic.id}");
        expect(topic.ayat, isNotEmpty, reason: topic.id);
        for (final ayah in topic.ayat) {
          expect(ayah.text.trim(), isNotEmpty, reason: topic.id);
          expect(ayah.surah, inInclusiveRange(1, 114));
          expect(ayah.ayah, greaterThan(0));
        }
      }
      expect(repo.questions.length, 6);
    });

    test('normalizeArabic strips diacritics and unifies letters', () {
      expect(normalizeArabic("الصَّبْرُ"), "الصبر");
      expect(normalizeArabic("إِيمَان"), "ايمان");
      expect(normalizeArabic("رَحْمَة"), "رحمه");
    });

    test('search works without diacritics and with feelings', () {
      expect(repo.search("قلقان").map((t) => t.id), contains("peace"));
      expect(repo.search("الصبر").map((t) => t.id), contains("sabr"));
      expect(repo.search("الصَّبر").map((t) => t.id), contains("sabr"));
      expect(repo.search("توبة").map((t) => t.id), contains("tawbah"));
      // كلمة قصيرة ماينفعش ترجّع كل المواضيع
      expect(repo.search("هم").length, lessThan(repo.topics.length));
      expect(repo.search(""), isEmpty);
    });

    test('topicsOf finds the topics of an ayah', () {
      final first = repo.topics.first.ayat.first;
      expect(
        repo.topicsOf(first.surah, first.ayah).map((t) => t.id),
        contains(repo.topics.first.id),
      );
      expect(repo.topicsOf(114, 999), isEmpty);
    });
  });

  group('widgets', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      Injection.getIt
        ..allowReassignment = true
        ..registerSingleton<TopicsRepo>(repo)
        ..registerSingleton<WhyRepo>(
          WhyRepo()..loadFromJson(File(WhyRepo.assetPath).readAsStringSync()),
        )
        ..registerSingleton<TadabburRepo>(
          TadabburRepo(
            localStorageService: LocalStorageService(sharedPreferences: prefs),
          ),
        );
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

    testWidgets('topics screen renders and filters', (tester) async {
      smallPhone(tester);
      await tester.pumpWidget(app(const TopicsScreen()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(repo.topics.first.title), findsWidgets);
    });

    testWidgets('every topic details screen renders on a small phone', (
      tester,
    ) async {
      smallPhone(tester);
      for (final topic in repo.topics) {
        await tester.pumpWidget(app(TopicDetailsScreen(topicId: topic.id)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: topic.id);
        expect(find.text(topic.title), findsWidgets, reason: topic.id);
      }
    });

    testWidgets('tadabbur tab shows topics and questions', (tester) async {
      smallPhone(tester);
      final ayah = repo.topics.first.ayat.first;
      await tester.pumpWidget(
        app(
          Scaffold(
            body: SingleChildScrollView(
              child: TadabburTab(
                surah: ayah.surah,
                ayah: ayah.ayah,
                surahName: ayah.surahName,
                ayahText: ayah.text,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(repo.topics.first.title), findsOneWidget);
      expect(find.text(repo.questions.first.question), findsOneWidget);
    });
  });
}
