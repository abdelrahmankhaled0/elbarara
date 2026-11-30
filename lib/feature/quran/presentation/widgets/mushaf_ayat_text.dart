import 'package:elbarara/core/utils/app_colors.dart';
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
    required this.onAyahTap,
  });
  final List<QuranVerse> verses;
  final int? highlightedAyah;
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
                  backgroundColor: AppColors.goldColorLight.withValues(
                    alpha: 0.25,
                  ),
                )
              : null,
        ),
      );
    }
    return Text.rich(
      TextSpan(children: spans),
      textAlign: TextAlign.justify,
      style: TextStyle(
        fontFamily: AppFonts.amiriFont,
        fontSize: 21.sp,
        height: 2.1,
        color: AppColors.textColorLight,
      ),
    );
  }
}
