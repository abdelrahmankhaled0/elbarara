import 'dart:convert';

import 'package:elbarara/core/utils/arabic_normalize.dart';
import 'package:elbarara/feature/topics/data/models/quran_topic.dart';
import 'package:flutter/services.dart';

// مواضيع القرآن وأسئلة التدبر: ملف جوّه الأبلكيشن
// البحث هنا بيشتغل من غير نت ومن غير تشكيل (عكس البحث في نص الآيات)
class TopicsRepo {
  static const String assetPath = "assets/data/quran_topics.json";

  List<QuranTopic> topics = [];
  List<TadabburQuestion> questions = [];

  Future<void> load([AssetBundle? bundle]) async {
    try {
      final raw = await (bundle ?? rootBundle).loadString(assetPath);
      loadFromJson(raw);
      // FlutterError (مش Exception) لو الملف مش موجود، فبنمسك أي حاجة
    } catch (_) {
      topics = [];
      questions = [];
    }
  }

  void loadFromJson(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    topics = [
      for (final item in json["topics"] as List)
        QuranTopic.fromJson(Map<String, dynamic>.from(item as Map)),
    ];
    questions = [
      for (final item in json["tadabburQuestions"] as List? ?? [])
        TadabburQuestion.fromJson(Map<String, dynamic>.from(item as Map)),
    ];
  }

  QuranTopic? byId(String id) =>
      topics.where((topic) => topic.id == id).firstOrNull;

  // بيدوّر في اسم الموضوع والكلمات المرتبطة بيه
  // "قلقان" بتلاقي "قلق"، و"الصبر" بتلاقي "صبر"
  List<QuranTopic> search(String query) {
    final words = normalizeArabic(query)
        .split(' ')
        .map(_stripPrefix)
        .where((word) => word.length >= 2)
        .toList();
    if (words.isEmpty) return [];
    return topics.where((topic) {
      final haystack = [
        topic.title,
        ...topic.keywords,
      ].map((text) => _stripPrefix(normalizeArabic(text))).toList();
      return words.any(
        (word) => haystack.any(
          // الكلمات القصيرة (زي "هم") مش بنعكسها عشان متطلعش في كل حاجة
          (item) =>
              item.contains(word) || (item.length >= 3 && word.contains(item)),
        ),
      );
    }).toList();
  }

  // المواضيع اللي الآية دي فيها (عشان نظهرها في تفاصيل الآية)
  List<QuranTopic> topicsOf(int surah, int ayah) => topics
      .where(
        (topic) =>
            topic.ayat.any((item) => item.surah == surah && item.ayah == ayah),
      )
      .toList();

  // بنشيل "ال" عشان "الصبر" و"صبر" يبقوا زي بعض
  static String _stripPrefix(String word) =>
      word.length > 3 && word.startsWith("ال") ? word.substring(2) : word;
}
