import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/feature/home/presentation/widgets/quick_access_item.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuickAccessSection extends StatelessWidget {
  const QuickAccessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        title: "القبلة",
        icon: Icons.explore_outlined,
        onTap: () => AppNavigation.push(context, AppRoutes.qibla),
      ),
      (
        title: "حاسبة الزكاة",
        icon: Icons.calculate_outlined,
        onTap: () => AppNavigation.push(context, AppRoutes.zakat),
      ),
      (
        title: "المتشابهات",
        icon: Icons.compare_arrows_rounded,
        onTap: () => AppNavigation.push(context, AppRoutes.mutashabihat),
      ),
      (
        title: "الأدعية",
        icon: Icons.auto_awesome_outlined,
        // الأدعية تاب في الـ bottom navigation، فبنروحله بـ go مش push
        onTap: () => AppNavigation.go(context, AppRoutes.azkar),
      ),
    ];

    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i != 0) Gap(8.w),
          Expanded(
            child: QuickAccessItem(
              title: items[i].title,
              icon: items[i].icon,
              onTap: items[i].onTap,
            ),
          ),
        ],
      ],
    );
  }
}
