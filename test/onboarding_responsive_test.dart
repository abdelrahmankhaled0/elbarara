import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/onboarding/screens/onboarding_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // موبايل صغير، موبايل عادي، موبايل بالعرض، تابلت
  const sizes = {
    'small phone': Size(320, 568),
    'phone': Size(390, 844),
    'landscape phone': Size(740, 360),
    'tablet': Size(1024, 1366),
  };

  for (final entry in sizes.entries) {
    testWidgets('onboarding fits on ${entry.key}', (tester) async {
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(360, 690),
          builder: (context, child) => MaterialApp(
            theme: AppTheme.lightMode,
            home: const Directionality(
              textDirection: TextDirection.rtl,
              child: OnboardingScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text("القرآن والتدبّر"), findsOneWidget);

      // نعدّي على الصفحتين التانيين
      for (final title in ["الأذكار والأدعية والسنن", "أدوات المسلم الشاملة"]) {
        await tester.tap(find.text("التالي"));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(title), findsOneWidget);
      }
      expect(find.text("ابدأ الآن"), findsOneWidget);
    });
  }
}
