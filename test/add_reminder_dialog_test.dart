import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/feature/notification_settings/presentation/screens/notification_settings_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<Future<({String title, TimeOfDay time})?> Function()> setUpDialog(
    WidgetTester tester,
  ) async {
    late BuildContext savedContext;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, child) => MaterialApp(
          theme: AppTheme.lightMode,
          home: Builder(
            builder: (context) {
              savedContext = context;
              return const Scaffold();
            },
          ),
        ),
      ),
    );
    return () => showAddReminderDialog(savedContext);
  }

  testWidgets('closing with the back button while typing does not crash', (
    tester,
  ) async {
    final open = await setUpDialog(tester);
    await tester.pumpAndSettle();
    final result = open();
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'ذكر');
    await tester.pump();

    // زرار الرجوع بتاع الموبايل
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(await result, isNull);
    expect(find.byType(TextField), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('save returns the typed title', (tester) async {
    final open = await setUpDialog(tester);
    await tester.pumpAndSettle();
    final result = open();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'سبحان الله');
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    final value = await result;
    expect(value?.title, 'سبحان الله');
    expect(value?.time, const TimeOfDay(hour: 12, minute: 0));
  });
}
