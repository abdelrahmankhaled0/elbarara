import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/qibla/presentation/widgets/compass_dial_painter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QiblaCompass extends StatelessWidget {
  const QiblaCompass({
    super.key,
    required this.heading,
    required this.qiblaDirection,
  });

  // اتجاه الموبايل من الشمال (من حساس البوصلة)
  final double heading;
  // اتجاه القبلة من الشمال (من الـ API)
  final double qiblaDirection;

  double _toRadians(double degrees) => degrees * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    final size = 270.r;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // وش البوصلة بيلف عكس اتجاه الموبايل عشان الشمال يفضل شمال
          Transform.rotate(
            angle: _toRadians(-heading),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: Size(size, size),
                  painter: CompassDialPainter(colors: context.colors),
                ),
                // الكعبة متثبتة على حافة البوصلة عند درجة القبلة
                Transform.rotate(
                  angle: _toRadians(qiblaDirection),
                  child: SizedBox(
                    width: size,
                    height: size,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: const _KaabaIcon(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // الإبرة بتشاور على القبلة
          Transform.rotate(
            angle: _toRadians(qiblaDirection - heading),
            child: CustomPaint(
              size: Size(20.r, size * 0.5),
              painter: _NeedlePainter(goldColor: context.colors.gold),
            ),
          ),
          Container(
            width: 16.r,
            height: 16.r,
            decoration: BoxDecoration(
              color: context.colors.card,
              shape: BoxShape.circle,
              border: Border.all(color: context.colors.gold, width: 3),
            ),
          ),
        ],
      ),
    );
  }
}

class _KaabaIcon extends StatelessWidget {
  const _KaabaIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30.r,
      height: 30.r,
      decoration: BoxDecoration(
        color: AppTheme.kaaba,
        borderRadius: BorderRadius.circular(4.r),
        boxShadow: [
          BoxShadow(
            color: context.colors.gold.withValues(alpha: 0.4),
            blurRadius: 16,
          ),
        ],
      ),
      alignment: Alignment(0, -0.45),
      child: Container(height: 4.r, color: context.colors.gold),
    );
  }
}

class _NeedlePainter extends CustomPainter {
  _NeedlePainter({required this.goldColor});
  final Color goldColor;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    // النص اللي فوق (دهبي) بيشاور على القبلة
    final top = Path()
      ..moveTo(centerX, 0)
      ..lineTo(centerX + size.width / 3, centerY)
      ..lineTo(centerX - size.width / 3, centerY)
      ..close();
    final bottom = Path()
      ..moveTo(centerX, size.height * 0.75)
      ..lineTo(centerX + size.width / 3, centerY)
      ..lineTo(centerX - size.width / 3, centerY)
      ..close();
    canvas.drawPath(top, Paint()..color = goldColor);
    canvas.drawPath(bottom, Paint()..color = const Color(0XFFC9C9C9));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) =>
      (oldDelegate as _NeedlePainter).goldColor != goldColor;
}
