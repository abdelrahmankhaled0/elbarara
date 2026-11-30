// الـ extra اللي بنبعته لشاشة المصحف: يا سورة يا جزء
class QuranReaderArgs {
  final int? surah;
  final int? juz;
  // لو جاي من "متابعة القراءة" أو البحث بنلوّن الآية دي ونروح لها
  final int? initialAyah;

  const QuranReaderArgs.surah(int this.surah, {this.initialAyah}) : juz = null;
  const QuranReaderArgs.juz(int this.juz) : surah = null, initialAyah = null;
}
