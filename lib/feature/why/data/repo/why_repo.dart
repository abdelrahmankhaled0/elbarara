import 'dart:convert';

import 'package:elbarara/feature/why/data/models/why_article.dart';
import 'package:flutter/services.dart';

// مقالات "ليه؟": ملف جوّه الأبلكيشن (مجاني وبيشتغل من غير نت)
class WhyRepo {
  static const String assetPath = "assets/data/why_articles.json";

  // ids ثابتة بنستخدمها في اللينكات من الشاشات التانية
  static const String asmaId = "asma";
  static const String tadabburId = "tadabbur";

  List<WhyArticle> articles = [];

  Future<void> load([AssetBundle? bundle]) async {
    try {
      final raw = await (bundle ?? rootBundle).loadString(assetPath);
      loadFromJson(raw);
      // FlutterError (مش Exception) لو الملف مش موجود، فبنمسك أي حاجة
    } catch (_) {
      articles = [];
    }
  }

  void loadFromJson(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    articles = [
      for (final item in json["articles"] as List)
        WhyArticle.fromJson(Map<String, dynamic>.from(item as Map)),
    ];
  }

  WhyArticle? byId(String id) =>
      articles.where((article) => article.id == id).firstOrNull;

  // سؤال اليوم: بيتغير كل يوم وثابت طول اليوم
  WhyArticle? articleOfDay([DateTime? date]) {
    if (articles.isEmpty) return null;
    final day = date ?? DateTime.now();
    final dayOfYear = day.difference(DateTime(day.year)).inDays;
    return articles[dayOfYear % articles.length];
  }
}
