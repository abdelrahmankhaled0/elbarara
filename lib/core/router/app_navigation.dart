import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppNavigation {
  // بترجع Future بيخلص لما الشاشة تتقفل (لو محتاج تعمل حاجة بعد الرجوع)
  static Future<T?> push<T>(
    BuildContext context,
    String newScreen, {
    Object? extra,
  }) {
    return context.push<T>(newScreen, extra: extra);
  }

  static void pushReplaceMent(
    BuildContext context,
    String newScreen, {
    Object? extra,
  }) {
    context.pushReplacement(newScreen, extra: extra);
  }

  // بتنقل لتاب في الـ bottom navigation (زي الأذكار) من غير ما تعمل push فوق الشاشة
  static void go(BuildContext context, String newScreen, {Object? extra}) {
    context.go(newScreen, extra: extra);
  }

  static void pop(BuildContext context) {
    context.pop();
  }
}
