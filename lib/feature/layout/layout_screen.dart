import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  static const int azkarTabIndex = 2;

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  final _pendingAzkar =
      Injection.getIt<NotificationService>().pendingAzkarCategory;

  @override
  void initState() {
    super.initState();
    _pendingAzkar.addListener(_openAzkarTab);
    // لو الأبلكيشن اتفتح من إشعار أذكار وهو مقفول
    WidgetsBinding.instance.addPostFrameCallback((_) => _openAzkarTab());
  }

  // المستخدم داس على إشعار أذكار: نروح لتاب الأذكار
  void _openAzkarTab() {
    if (!mounted || _pendingAzkar.value == null) return;
    widget.navigationShell.goBranch(LayoutScreen.azkarTabIndex);
  }

  @override
  void dispose() {
    _pendingAzkar.removeListener(_openAzkarTab);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final navigationShell = widget.navigationShell;
    return Scaffold(
      body: navigationShell,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "الرئيسية",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            label: "القرآن",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_outlined),
            label: "الأذكار",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule_outlined),
            label: "المواقيت",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets_rounded),
            label: "المزيد",
          ),
        ],
      ),
    );
  }
}
