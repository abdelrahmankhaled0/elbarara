import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_cubit.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_states.dart';
import 'package:elbarara/feature/more/presentation/widgets/adhan_notifications_card.dart';
import 'package:elbarara/feature/more/presentation/widgets/more_zakat_card.dart';
import 'package:elbarara/feature/more/presentation/widgets/storage_card.dart';
import 'package:elbarara/feature/more/presentation/widgets/theme_toggle_card.dart';
import 'package:elbarara/feature/more/presentation/widgets/tool_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MoreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = MoreCubit.get(context);
    final tools = [
      (
        title: "تدبراتي",
        subtitle: "آيات معلّمة بالتاجز",
        icon: Icons.bookmarks_outlined,
        route: AppRoutes.tadabbur,
      ),
      (
        title: "دروس وكورسات",
        subtitle: "مع مشايخ موثوقين",
        icon: Icons.school_outlined,
        route: AppRoutes.courses,
      ),
      (
        title: "آيات حسب الموضوع",
        subtitle: "صبر، رزق، قلق...",
        icon: Icons.topic_outlined,
        route: AppRoutes.topics,
      ),
      (
        title: "ليه؟",
        subtitle: "الحكمة من العبادات",
        icon: Icons.help_outline_rounded,
        route: AppRoutes.why,
      ),
      (
        title: "أسماء الله الحسنى",
        subtitle: "٩٩ اسمًا",
        icon: Icons.menu_book_outlined,
        route: AppRoutes.asmaUlHusna,
      ),
      (
        title: "معاني الأسماء",
        subtitle: "أولاد وبنات",
        icon: Icons.person_outline_rounded,
        route: AppRoutes.islamicNames,
      ),
      (
        title: "التقويم الهجري",
        subtitle: "الأحداث والأهلة",
        icon: Icons.calendar_month_outlined,
        route: AppRoutes.hijriCalendar,
      ),
      (
        title: "اتجاه القبلة",
        subtitle: "بوصلة تفاعلية",
        icon: Icons.explore_outlined,
        route: AppRoutes.qibla,
      ),
      (
        title: "متشابهات القرآن",
        subtitle: "مقارنة الآيات",
        icon: Icons.compare_arrows_rounded,
        route: AppRoutes.mutashabihat,
      ),
      (
        title: "جدول رمضان",
        subtitle: "السحور والإفطار",
        icon: Icons.schedule_outlined,
        route: AppRoutes.ramadan,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<MoreCubit, MoreStates>(
          listener: (context, state) {
            if (state is MoreAdhanPermissionDeniedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "لازم تسمح بالإشعارات من إعدادات الموبايل عشان يوصلك الأذان",
                    style: TextStyle(fontFamily: AppFonts.cairoFont),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "المزيد",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                      height: 1.4,
                    ),
                  ),
                  Text(
                    "أدوات إسلامية ومعرفة",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      color: context.colors.muted,
                    ),
                  ),
                  Gap(16.h),
                  MoreZakatCard(
                    prices: cubit.prices,
                    onTap: () => AppNavigation.push(context, AppRoutes.zakat),
                  ),
                  Gap(12.h),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: tools.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10.h,
                      crossAxisSpacing: 10.w,
                      mainAxisExtent: 120.h,
                    ),
                    itemBuilder: (context, index) => ToolCard(
                      title: tools[index].title,
                      subtitle: tools[index].subtitle,
                      icon: tools[index].icon,
                      onTap: () =>
                          AppNavigation.push(context, tools[index].route),
                    ),
                  ),
                  Gap(16.h),
                  AdhanNotificationsCard(
                    isEnabled: cubit.isAdhanEnabled,
                    onChanged: cubit.toggleAdhan,
                    onTap: () async {
                      await AppNavigation.push(
                        context,
                        AppRoutes.notificationSettings,
                      );
                      // يمكن المستخدم غيّر حاجة هناك
                      cubit.refreshAdhan();
                    },
                  ),
                  Gap(10.h),
                  StorageCard(
                    onTap: () => AppNavigation.push(context, AppRoutes.storage),
                  ),
                  Gap(10.h),
                  const ThemeToggleCard(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
