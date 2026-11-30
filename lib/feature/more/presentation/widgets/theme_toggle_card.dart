import 'package:elbarara/core/theme/theme_cubit.dart';
import 'package:elbarara/core/theme/theme_states.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// كارت "المظهر" من التصميم: التبديل بين الوضع الفاتح والداكن
class ThemeToggleCard extends StatelessWidget {
  const ThemeToggleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        final cubit = ThemeCubit.get(context);
        final isDark = cubit.isDark(context);
        return AppCard(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              Container(
                width: 42.r,
                height: 42.r,
                decoration: BoxDecoration(
                  color: context.colors.gold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                  color: context.colors.gold,
                ),
              ),
              Gap(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "المظهر",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.text,
                      ),
                    ),
                    Text(
                      isDark ? "الوضع الداكن" : "الوضع الفاتح",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 11.sp,
                        color: context.colors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isDark,
                onChanged: cubit.setDark,
                activeThumbColor: Colors.white,
                activeTrackColor: context.colors.primary,
              ),
            ],
          ),
        );
      },
    );
  }
}
