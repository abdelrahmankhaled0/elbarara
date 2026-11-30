import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_cubit.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// اختيار الصلوات اللي يوصل لها إشعار
void showAdhanPrayersSheet(BuildContext context) {
  final cubit = MoreCubit.get(context);
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.bgColorLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (context) => BlocProvider.value(
      value: cubit,
      child: BlocBuilder<MoreCubit, MoreStates>(
        builder: (context, state) {
          final enabled = cubit.enabledPrayers;
          return Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.borderColorLight,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                Gap(16.h),
                Text(
                  "إشعارات الأذان",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textColorLight,
                  ),
                ),
                Text(
                  "اختار الصلوات اللي عايز يوصلك إشعار بموعد أذانها",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    color: AppColors.lightColorLight,
                  ),
                ),
                Gap(12.h),
                for (final prayer in fivePrayers)
                  Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    decoration: BoxDecoration(
                      color: AppColors.cardColorLight,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.borderColorLight),
                    ),
                    child: Row(
                      children: [
                        Text(
                          prayer.name,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textColorLight,
                          ),
                        ),
                        const Spacer(),
                        Switch(
                          value: enabled.contains(prayer.key),
                          onChanged: (value) =>
                              cubit.togglePrayer(prayer.key, value),
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.primaryColorLight,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    ),
  );
}
