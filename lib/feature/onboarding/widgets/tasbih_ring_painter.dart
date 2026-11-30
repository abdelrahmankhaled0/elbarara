import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class TasbihRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width * 0.433;
    final w = size.width * 0.047;

    canvas.drawCircle(
      c,
      r * 1.1,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Color(0XFFE2C25A).withValues(alpha: 0.55),
            Color(0XFFE2C25A).withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..color = AppColors.borderColorLight,
    );
    final paintGold = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..color = AppColors.goldColorLight;
    const sweep = math.pi / 12;

    for (var i = 0; i < 4; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        i * math.pi / 2 - sweep / 2,
        sweep,
        false,
        paintGold,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
