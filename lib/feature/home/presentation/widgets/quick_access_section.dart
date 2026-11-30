import 'package:elbarara/feature/home/presentation/widgets/quick_access_item.dart';
import 'package:elbarara/feature/home/presentation/widgets/show_coming_soon.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuickAccessSection extends StatelessWidget {
  const QuickAccessSection({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: لما الشاشات دي تتعمل نبدّل showComingSoon بـ AppNavigation.push
    final items = [
      (title: "القبلة", icon: Icons.explore_outlined),
      (title: "حاسبة الزكاة", icon: Icons.calculate_outlined),
      (title: "المتشابهات", icon: Icons.compare_arrows_rounded),
      (title: "الأدعية", icon: Icons.auto_awesome_outlined),
    ];

    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i != 0) Gap(8.w),
          Expanded(
            child: QuickAccessItem(
              title: items[i].title,
              icon: items[i].icon,
              onTap: () => showComingSoon(context),
            ),
          ),
        ],
      ],
    );
  }
}
