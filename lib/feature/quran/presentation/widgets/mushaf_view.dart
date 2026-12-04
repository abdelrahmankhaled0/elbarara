import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/quran/data/models/reader_surah_group.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';
import 'package:elbarara/feature/quran/presentation/widgets/mushaf_ayat_text.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_banner.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// وضع المصحف: الآيات ورا بعض جوّه إطار دهبي
class MushafView extends StatelessWidget {
  const MushafView({
    super.key,
    required this.groups,
    required this.highlightOf,
    required this.readingMarkOf,
    required this.onAyahTap,
    required this.chunkKeyOf,
  });
  final List<ReaderSurahGroup> groups;
  // بترجع رقم الآية الملوّنة في السورة دي (أو null)
  final int? Function(int surah) highlightOf;
  // رقم الآية اللي عليها علامة "وقفت هنا" في السورة دي (أو null)
  final int? Function(int surah) readingMarkOf;
  final void Function(ReaderSurahGroup group, QuranVerse verse) onAyahTap;
  // key لكل جزء من النص عشان نقدر نعمل scroll للآية
  final GlobalKey Function(int surah, int ayah) chunkKeyOf;

  // بنقسم السورة لقطع صغيرة (١٠ آيات) عشان الرسم يبقى أخف ونقدر نروح لأي آية
  static const int chunkSize = 10;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: context.colors.paper,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.gold, width: 1.5),
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.colors.gold.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: [
            for (final group in groups) ...[
              // لو الجزء بيبدأ من نص سورة مش بنحط عنوانها
              if (group.verses.first.ayah == 1)
                SurahBanner(
                  name: group.name,
                  showBismillah: group.showBismillah,
                ),
              for (var i = 0; i < group.verses.length; i += chunkSize)
                Builder(
                  builder: (context) {
                    final chunk = group.verses.sublist(
                      i,
                      (i + chunkSize).clamp(0, group.verses.length),
                    );
                    return SizedBox(
                      key: chunkKeyOf(group.surah, chunk.first.ayah ?? 0),
                      width: double.infinity,
                      child: MushafAyatText(
                        verses: chunk,
                        highlightedAyah: highlightOf(group.surah),
                        readingMarkAyah: readingMarkOf(group.surah),
                        onAyahTap: (verse) => onAyahTap(group, verse),
                      ),
                    );
                  },
                ),
              Gap(8.h),
            ],
            Text(
              "( اضغط على أي آية لعرض التفسير والمعاني والمتشابهات )",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 10.sp,
                color: context.colors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
