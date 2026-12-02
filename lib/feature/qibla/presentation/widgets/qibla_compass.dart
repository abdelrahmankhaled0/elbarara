import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/qibla/presentation/widgets/compass_dial_painter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// البوصلة:
// - المؤشر اللي فوق ثابت وبيمثّل اتجاه مقدمة الموبايل
// - وش البوصلة (ومعاه الكعبة) بيلف عكس اتجاه الموبايل عشان الشمال يفضل شمال
// - لف الموبايل لحد ما الكعبة تيجي تحت المؤشر = انت في اتجاه القبلة
class QiblaCompass extends StatelessWidget {
  const QiblaCompass({
    super.key,
    required this.heading,
    required this.qiblaDirection,
    required this.isAligned,
  });

  // اتجاه الموبايل من الشمال الحقيقي (من حساس البوصلة)
  final double heading;
  // اتجاه القبلة من الشمال الحقيقي
  final double qiblaDirection;
  final bool isAligned;

  double _toRadians(double degrees) => degrees * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    final size = 270.r;
    final pointerColor = isAligned
        ? context.colors.primary
        : context.colors.gold;
    return SizedBox(
      width: size,
      height: size + 18.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 18.r,
            child: Transform.rotate(
              angle: _toRadians(-heading),
              child: SizedBox(
                width: size,
                height: size,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(size, size),
                      painter: CompassDialPainter(colors: context.colors),
                    ),
                    // خط من المركز للكعبة عشان يبان اتجاهها بوضوح
                    Transform.rotate(
                      angle: _toRadians(qiblaDirection),
                      child: CustomPaint(
                        size: Size(size, size),
                        painter: _QiblaLinePainter(color: context.colors.gold),
                      ),
                    ),
                    // الكعبة متثبتة على حافة البوصلة عند درجة القبلة
                    Transform.rotate(
                      angle: _toRadians(qiblaDirection),
                      child: SizedBox(
                        width: size,
                        height: size,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: EdgeInsets.only(top: 14.r),
                            // الكعبة نفسها بتفضل معدولة مهما البوصلة لفّت
                            child: Transform.rotate(
                              angle: _toRadians(heading - qiblaDirection),
                              child: _KaabaIcon(isAligned: isAligned),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // المؤشر الثابت: اتجاه الموبايل
          Positioned(
            top: 0,
            child: CustomPaint(
              size: Size(22.r, 20.r),
              painter: _PointerPainter(color: pointerColor),
            ),
          ),
          Positioned(
            top: 18.r + size / 2 - 8.r,
            child: Container(
              width: 16.r,
              height: 16.r,
              decoration: BoxDecoration(
                color: context.colors.card,
                shape: BoxShape.circle,
                border: Border.all(color: pointerColor, width: 3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KaabaIcon extends StatelessWidget {
  const _KaabaIcon({required this.isAligned});
  final bool isAligned;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: isAligned ? 36.r : 30.r,
      height: isAligned ? 36.r : 30.r,
      decoration: BoxDecoration(
        color: AppTheme.kaaba,
        borderRadius: BorderRadius.circular(4.r),
        boxShadow: [
          BoxShadow(
            color: (isAligned ? context.colors.primary : context.colors.gold)
                .withValues(alpha: isAligned ? 0.7 : 0.4),
            blurRadius: isAligned ? 22 : 16,
          ),
        ],
      ),
      alignment: const Alignment(0, -0.45),
      child: Container(height: 4.r, color: context.colors.gold),
    );
  }
}

// مثلث صغير فوق البوصلة بيشاور لتحت
class _PointerPainter extends CustomPainter {
  _PointerPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PointerPainter oldDelegate) =>
      oldDelegate.color != color;
}

// خط متقطع من المركز لحد الكعبة
class _QiblaLinePainter extends CustomPainter {
  _QiblaLinePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final paint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final end = size.height * 0.18;
    for (var y = center.dy - 14; y > end; y -= 10) {
      canvas.drawLine(
        Offset(center.dx, y),
        Offset(center.dx, math.max(y - 5, end)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _QiblaLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
