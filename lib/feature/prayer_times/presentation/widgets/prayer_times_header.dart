import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PrayerTimesHeader extends StatelessWidget {
  const PrayerTimesHeader({
    super.key,
    required this.cityName,
    required this.isUpdatingLocation,
    required this.onUpdateLocation,
  });
  final String cityName;
  final bool isUpdatingLocation;
  final VoidCallback onUpdateLocation;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "المواقيت والقبلة",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textColorLight,
                  height: 1.4,
                ),
              ),
              // الضغط على اسم المدينة بيحدّث الموقع من الـ GPS
              InkWell(
                onTap: isUpdatingLocation ? null : onUpdateLocation,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      cityName,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 12.sp,
                        color: AppColors.lightColorLight,
                      ),
                    ),
                    Gap(4.w),
                    isUpdatingLocation
                        ? SizedBox(
                            width: 12.r,
                            height: 12.r,
                            child: CircularProgressIndicator(
                              strokeWidth: 1.5,
                              color: AppColors.goldColorLight,
                            ),
                          )
                        : Icon(
                            Icons.my_location_rounded,
                            size: 14.sp,
                            color: AppColors.goldColorLight,
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () => AppNavigation.push(context, AppRoutes.qibla),
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.shadowColorLight,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Text(
                  "القبلة",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColorLight,
                  ),
                ),
                Gap(6.w),
                Icon(
                  Icons.explore_outlined,
                  size: 16.sp,
                  color: AppColors.primaryColorLight,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
