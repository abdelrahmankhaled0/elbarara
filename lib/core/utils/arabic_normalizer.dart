// بتشيل التشكيل وبتوحّد أشكال الحروف عشان البحث يلاقي "الرحمن" حتى لو مكتوبة "ٱلرَّحْمَـٰنِ"
String normalizeArabic(String text) {
  return text
      .replaceAll(RegExp(r'[ً-ٰٟۖ-ۭـ]'), '')
      .replaceAll(RegExp(r'[أإآٱ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .trim();
}
