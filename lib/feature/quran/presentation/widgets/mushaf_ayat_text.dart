import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// مجموعة آيات ورا بعض في نص واحد زي المصحف، وكل آية بتتداس لوحدها
// Stateful عشان الـ TapGestureRecognizers لازم تتقفل (dispose)
class MushafAyatText extends StatefulWidget {
  const MushafAyatText({
    super.key,
    required this.verses,
    required this.highlightedAyah,
    this.readingMarkAyah,
    required this.onAyahTap,
  });
  final List<QuranVerse> verses;
  final int? highlightedAyah;
  final int? readingMarkAyah;
  final ValueChanged<QuranVerse> onAyahTap;

  @override
  State<MushafAyatText> createState() => _MushafAyatTextState();
}

class _MushafAyatTextState extends State<MushafAyatText> {
  final List<TapGestureRecognizer> _recognizers = [];

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _disposeRecognizers();
    final spans = <InlineSpan>[];
    for (final verse in widget.verses) {
      final recognizer = TapGestureRecognizer()
        ..onTap = () => widget.onAyahTap(verse);
      _recognizers.add(recognizer);
      final isHighlighted = verse.ayah == widget.highlightedAyah;
      spans.add(
        TextSpan(
          text:
              "${verse.arabic?.trim() ?? ''} ﴿${toArabicDigits((verse.ayah ?? 0).toString())}﴾ ",
          recognizer: recognizer,
          style: isHighlighted
              ? TextStyle(
                  backgroundColor: context.colors.gold.withValues(alpha: 0.25),
                )
              : null,
        ),
      );
      // علامة "وقفت هنا" بعد رقم الآية
      if (verse.ayah == widget.readingMarkAyah) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: EdgeInsetsDirectional.only(end: 4.w),
              child: Icon(
                Icons.where_to_vote_rounded,
                size: 20.sp,
                color: context.colors.gold,
              ),
            ),
          ),
        );
      }
    }
    return Text.rich(
      TextSpan(children: spans),
      textAlign: TextAlign.justify,
      style: TextStyle(
        fontFamily: AppFonts.amiriFont,
        fontSize: 21.sp,
        height: 2.1,
        color: context.colors.text,
      ),
    );
  }
}
