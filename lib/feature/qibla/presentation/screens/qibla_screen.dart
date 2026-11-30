import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_data.dart';
import 'package:elbarara/feature/qibla/presentation/cubit/qibla_cubit.dart';
import 'package:elbarara/feature/qibla/presentation/cubit/qibla_states.dart';
import 'package:elbarara/feature/qibla/presentation/widgets/compass_bearing_name.dart';
import 'package:elbarara/feature/qibla/presentation/widgets/qibla_compass.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(
              title: "اتجاه القبلة",
              subtitle: AppConstants.cityName,
            ),
            Expanded(
              child: BlocBuilder<QiblaCubit, QiblaStates>(
                builder: (context, state) {
                  if (state is QiblaGetDirectionErrorState) {
                    return ErrorRetryWidget(
                      onRetry: QiblaCubit.get(context).getQibla,
                    );
                  }
                  if (state is! QiblaGetDirectionSuccessState) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColorLight,
                      ),
                    );
                  }
                  return _QiblaBody(data: state.qiblaResponse.data!);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QiblaBody extends StatelessWidget {
  const _QiblaBody({required this.data});
  final QiblaData data;

  @override
  Widget build(BuildContext context) {
    final qibla = data.qiblaDirection ?? 0;
    final degrees = toArabicDigits(qibla.round().toString());

    // FlutterCompass.events بتبعت اتجاه الموبايل كل ما يتحرك
    // على الويب أو الأجهزة اللي مفيهاش حساس بوصلة بترجع null
    final compassStream = kIsWeb ? null : FlutterCompass.events;

    return StreamBuilder<CompassEvent>(
      stream: compassStream,
      builder: (context, snapshot) {
        final hasSensor =
            compassStream != null &&
            !snapshot.hasError &&
            snapshot.data?.heading != null;
        final heading = snapshot.data?.heading ?? 0;
        // الفرق بين اتجاه الموبايل والقبلة (من -180 لـ 180)
        final difference = ((qibla - heading + 540) % 360) - 180;
        final isAligned = hasSensor && difference.abs() < 5;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Gap(12.h),
              Text(
                "$degrees°",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 52.sp,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColorLight,
                ),
              ),
              Text(
                "${compassBearingName(data.compassBearing)} · $degrees درجة من الشمال",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  color: AppColors.lightColorLight,
                ),
              ),
              Gap(28.h),
              QiblaCompass(heading: heading, qiblaDirection: qibla),
              Gap(24.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isAligned
                      ? AppColors.shadowColorLight
                      : AppColors.goldColorLight.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isAligned
                          ? Icons.check_rounded
                          : Icons.screen_rotation_alt_rounded,
                      size: 18.sp,
                      color: isAligned
                          ? AppColors.primaryColorLight
                          : AppColors.goldColorLight,
                    ),
                    Gap(8.w),
                    Text(
                      !hasSensor
                          ? "البوصلة غير متاحة على هذا الجهاز"
                          : isAligned
                          ? "تم ضبط اتجاه القبلة"
                          : "أدر الهاتف حتى يشير السهم إلى الكعبة",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryColorLight,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.cardColorLight,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColors.borderColorLight),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        color: AppColors.shadowColorLight,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.location_on_outlined,
                        color: AppColors.primaryColorLight,
                      ),
                    ),
                    Gap(12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "المسافة إلى مكة المكرمة",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.lightColorLight,
                          ),
                        ),
                        Text(
                          "${toArabicDigits(NumberFormat('#,###').format(data.distanceKm ?? 0))} كم",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textColorLight,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      "تقريباً",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 11.sp,
                        color: AppColors.lightColorLight,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(16.h),
              Text(
                "أبعد الهاتف عن الأجسام المعدنية للحصول على دقة أفضل",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 11.sp,
                  color: AppColors.lightColorLight,
                ),
              ),
              Gap(16.h),
            ],
          ),
        );
      },
    );
  }
}
