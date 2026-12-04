import 'dart:convert';
import 'dart:io';

import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/audio_download_service.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/location_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/html_to_text.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_meanings_repo.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/widgets/allah_name_details_sheet.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir.dart';
import 'package:elbarara/feature/quran/data/models/tafsir/response/tafsir_response/tafsir_data.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/feature/why/presentation/screens/why_article_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// WebService وهمي: بيرجّع رد quran.com المتوقع وبيسجّل اللي اتطلب
class _FakeWebService implements WebService {
  String? requestedVerseKey;
  int? requestedId;

  @override
  Future<TafsirData> getQuranComTafsir({
    required int id,
    required String verseKey,
  }) async {
    requestedId = id;
    requestedVerseKey = verseKey;
    return TafsirData.fromJson({
      "tafsir": {
        "resource_id": 91,
        "text": "<p>الحمد لله &amp; الشكر</p><p>سطر <b>تاني</b></p>",
      },
    });
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final asmaRepo = AsmaMeaningsRepo()
    ..loadFromJson(File(AsmaMeaningsRepo.assetPath).readAsStringSync());
  final whyRepo = WhyRepo()
    ..loadFromJson(File(WhyRepo.assetPath).readAsStringSync());

  group('asma meanings', () {
    test('has the 99 names numbered 1..99', () {
      for (var number = 1; number <= 99; number++) {
        final meaning = asmaRepo.meaningOf(number: number);
        expect(meaning, isNotNull, reason: "missing $number");
        expect(meaning!.meaning, isNotEmpty);
        expect(meaning.effect, isNotEmpty);
      }
    });

    test('every name from the API matches its own meaning by name', () {
      final apiNames = jsonDecode(
        File('test/fixtures/asma_api_names.json').readAsStringSync(),
      ) as List;
      expect(apiNames, hasLength(99));
      for (final item in apiNames) {
        // بندوّر بالاسم بس (من غير رقم) عشان نتأكد إن المطابقة صح
        final meaning = asmaRepo.meaningOf(arabic: item["arabic"] as String);
        expect(meaning, isNotNull, reason: "no match for ${item["arabic"]}");
        expect(meaning!.number, item["number"]);
      }
    });
  });

  group('why articles', () {
    test('all articles are complete and ids used in links exist', () {
      expect(whyRepo.articles, isNotEmpty);
      for (final article in whyRepo.articles) {
        expect(article.title, isNotEmpty);
        expect(article.points, isNotEmpty);
        for (final item in article.evidence) {
          expect(item.ref, isNotEmpty, reason: article.id);
        }
      }
      expect(whyRepo.byId(WhyRepo.asmaId), isNotNull);
      expect(whyRepo.byId(WhyRepo.tadabburId), isNotNull);
    });

    test('article of the day is stable during the day and changes daily', () {
      final morning = whyRepo.articleOfDay(DateTime(2026, 3, 10, 6));
      final night = whyRepo.articleOfDay(DateTime(2026, 3, 10, 23));
      final tomorrow = whyRepo.articleOfDay(DateTime(2026, 3, 11, 6));
      expect(morning!.id, night!.id);
      expect(tomorrow!.id, isNot(morning.id));
    });
  });

  test('htmlToText strips tags and decodes entities', () {
    expect(
      htmlToText("<p>الحمد لله &amp; الشكر</p><p>سطر <b>تاني</b><br>ثالث</p>"),
      "الحمد لله & الشكر\n\nسطر تاني\nثالث",
    );
  });

  test('saadi tafsir comes from quran.com as plain text', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final webService = _FakeWebService();
    final repo = QuranRepo(
      webService: webService,
      userSettingsService: UserSettingsService(
        localStorageService: LocalStorageService(sharedPreferences: prefs),
        locationService: LocationService(),
      ),
      audioDownloadService: AudioDownloadService(),
    );
    final response = await repo.getTafsir(tafsir: "saadi", surah: 1, ayah: 2);
    expect(webService.requestedId, 91);
    expect(webService.requestedVerseKey, "1:2");
    final Tafsir? tafsir = response.data?.tafsir;
    expect(tafsir?.text, "الحمد لله & الشكر\n\nسطر تاني");

    await repo.setPreferredTafsir("saadi");
    expect(repo.preferredTafsir, "saadi");
  });

  group('widgets', () {
    setUp(() {
      Injection.getIt
        ..allowReassignment = true
        ..registerSingleton<AsmaMeaningsRepo>(asmaRepo)
        ..registerSingleton<WhyRepo>(whyRepo);
    });

    Widget app(Widget child) => ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => MaterialApp(
        theme: AppTheme.lightMode,
        home: Directionality(textDirection: TextDirection.rtl, child: child),
      ),
    );

    testWidgets('Allah name sheet shows the Arabic meaning and effect', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        app(
          Scaffold(
            body: AllahNameDetailsSheet(
              name: AllahName(
                number: 30,
                arabic: "اللَّطِيفُ",
                english: "The Subtle One",
                meaning: "The Most Gentle",
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.text(asmaRepo.meaningOf(number: 30)!.meaning),
        findsOneWidget,
      );
      expect(find.text("أثر الاسم في حياتك"), findsOneWidget);
    });

    testWidgets('why article renders on a small phone', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final article in whyRepo.articles) {
        await tester.pumpWidget(app(WhyArticleScreen(articleId: article.id)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: article.id);
        expect(find.text(article.title), findsOneWidget);
      }
    });
  });
}
