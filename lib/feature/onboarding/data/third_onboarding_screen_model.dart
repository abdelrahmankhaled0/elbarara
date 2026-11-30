import 'package:material_ui/material_ui.dart';

class ThirdOnboardingScreenModel {
  final IconData icon;
  final String lable;

  new({required this.icon, required this.lable});
}

List<ThirdOnboardingScreenModel> data = [
  ThirdOnboardingScreenModel(
    icon: (Icons.watch_later_outlined),
    lable: "مواقيت الصلاة",
  ),
  ThirdOnboardingScreenModel(
    icon: (Icons.explore_outlined),
    lable: "بوصلة القبلة",
  ),
  ThirdOnboardingScreenModel(
    icon: (Icons.calculate_outlined),
    lable: "حاسبة الزكاة",
  ),
  ThirdOnboardingScreenModel(
    icon: (Icons.calendar_month_outlined),
    lable: "التقويم الهجري",
  ),
];
