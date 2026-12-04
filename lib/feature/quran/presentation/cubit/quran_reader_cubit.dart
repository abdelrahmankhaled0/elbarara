import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/models/reader_surah_group.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:elbarara/feature/quran/data/quran_reader_args.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_reader_states.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع شاشة المصحف (بيعرض سورة أو جزء)
class QuranReaderCubit extends Cubit<QuranReaderStates> {
  QuranReaderCubit({
    required this.quranRepo,
    required this.tadabburRepo,
    required this.args,
  }) : selectedAyah = args.surah != null && args.initialAyah != null
           ? (surah: args.surah!, ayah: args.initialAyah!)
           : null,
       super(QuranReaderInitialState());
  static QuranReaderCubit get(BuildContext context) => BlocProvider.of(context);

  final QuranRepo quranRepo;
  final TadabburRepo tadabburRepo;
  final QuranReaderArgs args;

  bool get isJuz => args.juz != null;
  int currentMode = 0; // 0 = وضع المصحف ، 1 = وضع الدراسة
  List<ReaderSurahGroup> groups = [];
  SurahInfo? surahInfo;
  // الآية اللي المستخدم داس عليها (أو جاي لها من متابعة القراءة)
  ({int surah, int ayah})? selectedAyah;

  String get title {
    if (isJuz) return "الجزء ${toArabicDigits(args.juz.toString())}";
    return "سورة ${surahInfo?.nameArabic ?? ''}";
  }

  String get subtitle {
    final count = groups.fold<int>(0, (sum, g) => sum + g.verses.length);
    final countText = "${toArabicDigits(count.toString())} آيات";
    if (isJuz) return countText;
    final place = surahInfo?.revelationPlace == "makkah" ? "مكية" : "مدنية";
    return "$place · $countText";
  }

  void changeMode(int mode) {
    currentMode = mode;
    emit(QuranReaderChangeModeState());
  }

  Future<void> selectAyah(int surah, int ayah) async {
    selectedAyah = (surah: surah, ayah: ayah);
    await quranRepo.setLastRead(surah, ayah);
    emit(QuranReaderSelectAyahState());
  }

  // علامة "وقفت هنا" في السورة دي (لو موجودة)
  int? readingMarkOf(int surah) {
    final mark = quranRepo.readingMark;
    return mark?.surah == surah ? mark?.ayah : null;
  }

  bool isTadabburMarked(int surah, int ayah) =>
      tadabburRepo.isMarked(surah, ayah);

  // بعد ما شيت الآية يتقفل: ممكن العلامات اتغيرت
  void refreshMarks() => emit(QuranReaderMarksChangedState());

  Future<void> load() async {
    emit(QuranReaderLoadingState());
    try {
      final surahs = await quranRepo.getCachedSurahs();
      String nameOf(int number) =>
          surahs.where((s) => s.number == number).firstOrNull?.nameArabic ?? "";

      if (isJuz) {
        final response = await quranRepo.getJuz(args.juz!);
        groups = _groupBySurah(response.data?.verses ?? [], nameOf);
      } else {
        final response = await quranRepo.getSurahDetails(args.surah!);
        surahInfo = surahs.where((s) => s.number == args.surah).firstOrNull;
        groups = [
          ReaderSurahGroup(
            surah: args.surah!,
            name: nameOf(args.surah!),
            // الفاتحة البسملة آية منها، والتوبة مفيهاش بسملة
            showBismillah: args.surah != 1 && args.surah != 9,
            verses: response.data?.verses ?? [],
          ),
        ];
        // فتح سورة = بداية قراءة جديدة
        if (args.initialAyah == null) {
          await quranRepo.setLastRead(args.surah!, 1);
        }
      }
      emit(QuranReaderSuccessState());
    } on Exception catch (e) {
      emit(QuranReaderErrorState(error: e.toString()));
    }
  }

  // آيات الجزء بتيجي ورا بعض، فبنقسمها حسب السورة (رقم السورة من verse_key)
  List<ReaderSurahGroup> _groupBySurah(
    List<QuranVerse> verses,
    String Function(int) nameOf,
  ) {
    final result = <ReaderSurahGroup>[];
    for (final verse in verses) {
      final surah = int.tryParse(verse.verseKey?.split(":").first ?? "") ?? 0;
      if (result.isEmpty || result.last.surah != surah) {
        result.add(
          ReaderSurahGroup(
            surah: surah,
            name: nameOf(surah),
            showBismillah: verse.ayah == 1 && surah != 1 && surah != 9,
            verses: [],
          ),
        );
      }
      result.last.verses.add(verse);
    }
    return result;
  }
}
