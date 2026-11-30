import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

// بترسم وش البوصلة: الدايرة والشرطات وحروف الاتجاهات
class CompassDialPainter extends CustomPainter {
  CompassDialPainter({required this.colors});
  final AppColorsExtension colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    canvas.drawCircle(center, radius, Paint()..color = colors.card);
    canvas.drawCircle(
      center,
      radius - 2,
      Paint()
        ..color = colors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    final minorTick = Paint()
      ..color = colors.muted.withValues(alpha: 0.4)
      ..strokeWidth = 1;
    final majorTick = Paint()
      ..color = colors.gold
      ..strokeWidth = 2.5;

    // شرطة كل ٥ درجات، والشرطة الكبيرة كل ٣٠ درجة
    for (var degree = 0; degree < 360; degree += 5) {
      final isMajor = degree % 30 == 0;
      final angle = degree * math.pi / 180 - math.pi / 2;
      final outer = radius - 10;
      final inner = outer - (isMajor ? 16 : 7);
      canvas.drawLine(
        center + Offset(math.cos(angle), math.sin(angle)) * inner,
        center + Offset(math.cos(angle), math.sin(angle)) * outer,
        isMajor ? majorTick : minorTick,
      );
    }

    // ش = شمال ، ق = شرق ، ج = جنوب ، غ = غرب
    const letters = {0: "ش", 90: "ق", 180: "ج", 270: "غ"};
    letters.forEach((degree, letter) {
      final angle = degree * math.pi / 180 - math.pi / 2;
      final position =
          center + Offset(math.cos(angle), math.sin(angle)) * (radius - 48);
      final textPainter = TextPainter(
        text: TextSpan(
          text: letter,
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: degree == 0 ? colors.gold : colors.primary,
          ),
        ),
        textDirection: TextDirection.rtl,
      )..layout();
      textPainter.paint(
        canvas,
        position - Offset(textPainter.width / 2, textPainter.height / 2),
      );
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) =>
      (oldDelegate as CompassDialPainter).colors != colors;
}
