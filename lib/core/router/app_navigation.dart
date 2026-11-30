import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppNavigation {
  static void push(BuildContext context, String newScreen, {Object? extra}) {
    context.push(newScreen, extra: extra);
  }

  static void pushReplaceMent(
    BuildContext context,
    String newScreen, {
    Object? extra,
  }) {
    context.pushReplacement(newScreen, extra: extra);
  }

  static void pop(BuildContext context) {
    context.pop();
  }
}
