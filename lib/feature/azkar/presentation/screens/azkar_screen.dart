import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_cubit.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_states.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/duas_tab.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/hadith_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AzkarScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AzkarCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AzkarCubit, AzkarStates>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الأذكار والسنن",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w800,
                          color: context.colors.text,
                          height: 1.4,
                        ),
                      ),
                      Text(
                        "حصن المسلم ومكتبة الأحاديث",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 12.sp,
                          color: context.colors.muted,
                        ),
                      ),
                      Gap(12.h),
                      SegmentedTabs(
                        tabs: const ["الأذكار والأدعية", "الأحاديث"],
                        currentIndex: cubit.currentTab,
                        onChanged: cubit.changeTab,
                      ),
                    ],
                  ),
                ),
                Gap(12.h),
                Expanded(
                  child: cubit.currentTab == 0
                      ? DuasTab(state: state)
                      : HadithTab(state: state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
