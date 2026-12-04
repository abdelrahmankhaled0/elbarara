import 'dart:convert';

import 'package:elbarara/feature/asma_ul_husna/data/models/allah_name_meaning.dart';
import 'package:flutter/services.dart';

// معاني الأسماء الحسنى بالعربي: ملف جوّه الأبلكيشن (مجاني وبيشتغل من غير نت)
// لأن الـ API بيرجّع المعنى بالإنجليزي بس
class AsmaMeaningsRepo {
  static const String assetPath = "assets/data/asma_ul_husna_ar.json";

  final Map<int, AllahNameMeaning> _byNumber = {};
  final Map<String, AllahNameMeaning> _byName = {};
  List<String> sources = [];

  // بنقراه مرة واحدة في أول الأبلكيشن
  Future<void> load([AssetBundle? bundle]) async {
    try {
      final raw = await (bundle ?? rootBundle).loadString(assetPath);
      loadFromJson(raw);
      // FlutterError (مش Exception) لو الملف مش موجود، فبنمسك أي حاجة
    } catch (_) {
      // لو الملف مش موجود لأي سبب: الشاشات بتعرض المعنى الإنجليزي بس
    }
  }

  void loadFromJson(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    sources = (json["sources"] as List? ?? []).cast<String>();
    for (final item in json["names"] as List) {
      final meaning = AllahNameMeaning.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
      _byNumber[meaning.number] = meaning;
      _byName[normalize(meaning.name)] = meaning;
    }
  }

  // بندوّر بالاسم الأول (عشان لو ترتيب الـ API اتغير)، وبعدين بالرقم
  AllahNameMeaning? meaningOf({int? number, String? arabic}) {
    if (arabic != null) {
      final byName = _byName[normalize(arabic)];
      if (byName != null) return byName;
    }
    return number == null ? null : _byNumber[number];
  }

  // بنشيل التشكيل والمسافات ونوحّد أشكال الألف عشان المقارنة
  static String normalize(String text) => text
      .replaceAll(RegExp('[ً-ٰٟـ]'), '')
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll(RegExp(r'\s+'), '');
}
