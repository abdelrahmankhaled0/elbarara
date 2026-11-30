import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_states.dart';
import 'package:elbarara/feature/home/presentation/widgets/get_welcome_massage.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        // الداتا متاحة بس في حالة النجاح؛ غير كده null
        final data = state is HomeGetHijriDateSuccessState
            ? state.hijriDateResponse.data
            : null;
        final hijri = data?.hijri;
        final gregorian = data?.gregorian;
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0).r,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    padding: EdgeInsets.all(16).r,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
                        begin: AlignmentGeometry.topRight,
                        end: AlignmentGeometry.bottomLeft,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "السلام عليكم ورحمة الله",
                              style: TextStyle(
                                color: AppColors.textOnCard,
                                fontFamily: AppFonts.cairoFont,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),

                            CircleAvatar(
                              backgroundColor: Colors.white.withValues(
                                alpha: 0.12,
                              ),
                              child: Icon(
                                Icons.nightlight,
                                color: AppColors.goldColorLight,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          getWelcomeMassage(),
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            color: AppColors.textOnCard,
                            fontWeight: FontWeight.bold,
                            fontSize: 26.sp,
                          ),
                        ),
                        Gap(16.h),

                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Skeletonizer(
                            enabled: data == null,
                            effect: ShimmerEffect(highlightColor: Colors.white),
                            child: ListTile(
                              leading: Container(
                                width: 40.w,
                                height: 40.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primaryColorLight,
                                      AppColors.primaryColorLight,
                                      Color(0XFFF3E7B6),
                                      Color(0XFFF3E7B6),
                                    ],
                                    stops: [0, 0.5, 0.5, 1],
                                  ),
                                ),
                              ),
                              title: Text(
                                hijri != null
                                    ? "${toArabicDigits(hijri.day.toString())} ${hijri.monthArabic ?? ''} ${toArabicDigits(hijri.year.toString())} هـ"
                                    : "٠٠ ربيع الأول ١٤٤٨ هـ",
                                style: TextStyle(
                                  color: AppColors.goldColorLight,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: AppFonts.cairoFont,
                                ),
                              ),
                              subtitle: Text(
                                gregorian?.year != null &&
                                        gregorian?.month != null &&
                                        gregorian?.day != null
                                    ? DateFormat('EEEE d MMMM y', 'ar').format(
                                        DateTime(
                                          gregorian!.year!,
                                          gregorian.month!,
                                          gregorian.day!,
                                        ),
                                      )
                                    : "الجمعة ٢٧ نوفمبر ٢٠٢٦",
                                style: TextStyle(
                                  fontFamily: AppFonts.cairoFont,
                                  fontSize: 12.sp,
                                  color: AppColors.textOnCard,
                                ),
                              ),
                              trailing: ClipRRect(
                                borderRadius: BorderRadius.circular(16.r),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 8,
                                    sigmaY: 8,
                                  ),

                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.r,
                                      vertical: 4.r,
                                    ),
                                    color: Colors.white.withValues(alpha: 0.14),
                                    child: Text(
                                      data?.moon?.crescentVisibility?.tr() ??
                                          "مرئي",
                                      style: TextStyle(
                                        fontFamily: AppFonts.cairoFont,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textOnCard,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
