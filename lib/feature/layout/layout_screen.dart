import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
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
