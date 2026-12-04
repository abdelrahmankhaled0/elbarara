// بنوحّد النص العربي عشان المقارنة والبحث:
// بنشيل التشكيل والتطويل وعلامات المصحف، ونوحّد أشكال الألف والياء والتاء المربوطة
String normalizeArabic(String text, {bool removeSpaces = false}) {
  var result = text
      .replaceAll(RegExp('[ؐ-ًؚ-ٰٟۖ-ۭـ]'), '')
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll('ة', 'ه')
      .trim();
  result = removeSpaces
      ? result.replaceAll(RegExp(r'\s+'), '')
      : result.replaceAll(RegExp(r'\s+'), ' ');
  return result;
}
