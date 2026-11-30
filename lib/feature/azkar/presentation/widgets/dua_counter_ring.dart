import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// عدّاد التسبيح: دايرة بتتملي مع كل ضغطة (ضغطة طويلة = تصفير)
class DuaCounterRing extends StatelessWidget {
  const DuaCounterRing({
    super.key,
    required this.count,
    required this.target,
    required this.onTap,
    required this.onReset,
  });
  final int count;
  final int target;
  final VoidCallback onTap;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final isDone = count >= target;
    final size = 58.r;
    return GestureDetector(
      onTap: onTap,
      onLongPress: onReset,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: size,
              height: size,
              child: CircularProgressIndicator(
                value: target == 0 ? 0 : count / target,
                strokeWidth: 5,
                color: isDone ? context.colors.primary : context.colors.gold,
                backgroundColor: context.colors.border,
              ),
            ),
            Container(
              width: size - 14,
              height: size - 14,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isDone ? context.colors.primary : context.colors.tint,
                shape: BoxShape.circle,
              ),
              child: isDone
                  ? Icon(Icons.check_rounded, color: context.colors.onCard)
                  : Text(
                      toArabicDigits("$count/$target"),
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.text,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
