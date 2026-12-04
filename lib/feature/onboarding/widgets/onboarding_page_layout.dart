import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:material_ui/material_ui.dart';

// الهيكل المشترك لصفحات الـ onboarding:
// رسمة فوق + عنوان + وصف، والمسافات بتتوزع على حسب الشاشة
// - شاشة قصيرة أو الموبايل بالعرض: الصفحة بتعمل scroll بدل ما تضرب overflow
// - تابلت: المحتوى بيتحدد بعرض أقصى عشان ميتمطّش
class OnboardingPageLayout extends StatelessWidget {
  const OnboardingPageLayout({
    super.key,
    required this.illustrationBuilder,
    required this.title,
    required this.description,
  });

  // بياخد أقصى عرض وطول متاح للرسمة
  final Widget Function(BuildContext context, double maxWidth, double maxHeight)
  illustrationBuilder;
  final String title;
  final String description;

  static const double maxContentWidth = 480;

  @override
  Widget build(BuildContext context) {
    // حجم الخط بيكبر شوية مع الشاشة بس ليه حد أدنى وأقصى
    final textScale = (MediaQuery.sizeOf(context).shortestSide / 390).clamp(
      0.85,
      1.25,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.min(constraints.maxWidth, maxContentWidth);
        // الرسمة تاخد أكتر من نص الطول بشوية، ومنستخدمش أقل من 160
        final illustrationHeight = math.max(
          constraints.maxHeight * 0.55,
          160.0,
        );
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: SizedBox(
                width: width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Gap(8),
                    illustrationBuilder(context, width, illustrationHeight),
                    Gap(20),
                    Column(
                      children: [
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: context.colors.text,
                            fontWeight: FontWeight.bold,
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 24 * textScale,
                          ),
                        ),
                        Gap(8),
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: context.colors.muted,
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 15 * textScale,
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                    Gap(8),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
