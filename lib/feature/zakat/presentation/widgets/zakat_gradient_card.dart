import 'package:elbarara/core/utils/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// نفس التدرّج الأخضر بتاع كارت الهوم
class ZakatGradientCard extends StatelessWidget {
  const ZakatGradientCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
          begin: AlignmentGeometry.topRight,
          end: AlignmentGeometry.bottomLeft,
        ),
        image: AppTheme.greenCardPattern,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: child,
    );
  }
}
