import 'package:material_ui/material_ui.dart';

// الـ API بترجع أسماء الأقسام والمؤلفين والدرجات بالإنجليزي، فبنترجمها هنا
String duaCategoryName(String? id) => switch (id) {
  "morning" => "أذكار الصباح",
  "evening" => "أذكار المساء",
  "wudu" => "الوضوء والطهارة",
  "prayer" => "أدعية الصلاة",
  "after_prayer" => "أذكار بعد الصلاة",
  "sleep" => "النوم والاستيقاظ",
  "food" => "الطعام والشراب",
  "travel" => "السفر",
  "home" => "المنزل",
  "masjid" => "المسجد",
  "distress" => "الكرب والهم",
  "forgiveness" => "الاستغفار",
  "illness" => "المرض والشفاء",
  "weather" => "المطر والرعد والريح",
  "knowledge" => "طلب العلم",
  "parents" => "الوالدين",
  "guidance" => "الهداية",
  "gratitude" => "الشكر والحمد",
  "protection" => "التحصين",
  "dhikr" => "ذكر الله",
  "marriage" => "الزواج والأسرة",
  "hajj" => "الحج والعمرة",
  "grief" => "المصيبة والفقد",
  "children" => "الأبناء",
  "business" => "الرزق والعمل",
  "night_prayer" => "قيام الليل",
  "quran_recitation" => "تلاوة القرآن",
  _ => id ?? "",
};

IconData duaCategoryIcon(String? id) => switch (id) {
  "morning" => Icons.wb_sunny_outlined,
  "evening" => Icons.nightlight_round,
  "sleep" => Icons.bedtime_outlined,
  "travel" => Icons.flight_takeoff_rounded,
  "food" => Icons.restaurant_rounded,
  "masjid" => Icons.mosque_outlined,
  "home" => Icons.home_outlined,
  _ => Icons.auto_awesome_outlined,
};

String hadithAuthorName(String? key) => switch (key) {
  "bukhari" => "الإمام محمد بن إسماعيل البخاري",
  "muslim" => "الإمام مسلم بن الحجاج",
  "abudawud" => "الإمام أبو داود السجستاني",
  "tirmidhi" => "الإمام الترمذي",
  "ibnmajah" => "الإمام ابن ماجه",
  "nasai" => "الإمام النسائي",
  "malik" => "الإمام مالك بن أنس",
  "nawawi" => "الإمام النووي",
  "qudsi" => "أحاديث قدسية",
  "dehlawi" => "شاه ولي الله الدهلوي",
  _ => "",
};

// null = مفيش درجة في الـ API
String? hadithGradeName(String? grade) {
  if (grade == null || grade.isEmpty) return null;
  final value = grade.toLowerCase();
  if (value.contains("sahih")) return "صحيح";
  if (value.contains("hasan")) return "حسن";
  if (value.contains("da")) return "ضعيف";
  return grade;
}
