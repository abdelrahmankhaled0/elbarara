import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';

// مجموعة آيات من سورة واحدة (السورة = مجموعة واحدة، الجزء ممكن يبقى فيه كذا مجموعة)
class ReaderSurahGroup {
  final int surah;
  final String name;
  final bool showBismillah;
  final List<QuranVerse> verses;

  ReaderSurahGroup({
    required this.surah,
    required this.name,
    required this.showBismillah,
    required this.verses,
  });
}
