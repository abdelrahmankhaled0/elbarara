import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/prayer_methods.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/prayer_times/data/models/prayer_methods/response/prayer_methods_response/prayer_method.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

void showCalculationMethodsSheet(BuildContext context) {
  final cubit = PrayerTimesCubit.get(context)..getMethods();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.bgColorLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    // BlocProvider.value عشان الشيت يستخدم نفس الـ cubit بتاع الشاشة
    builder: (context) => BlocProvider.value(
      value: cubit,
      child: const CalculationMethodsSheet(),
    ),
  );
}

class CalculationMethodsSheet extends StatefulWidget {
  const CalculationMethodsSheet({super.key});

  @override
  State<CalculationMethodsSheet> createState() =>
      _CalculationMethodsSheetState();
}

class _CalculationMethodsSheetState extends State<CalculationMethodsSheet> {
  // الاختيار بيتحفظ بس لما يدوس "تأكيد"
  late String selectedMethod = PrayerTimesCubit.get(context).prayerMethod;

  String _subtitle(PrayerMethod method) {
    final fajr = method.fajrAngle ?? "";
    final isha = method.ishaAngle != null
        ? method.ishaAngle!
        : (method.ishaDescription?.contains("90") ?? false)
        ? "٩٠ دقيقة"
        : "";
    return toArabicDigits("الفجر $fajr · العشاء $isha").replaceAll(".", "٫");
  }

  @override
  Widget build(BuildContext context) {
    final cubit = PrayerTimesCubit.get(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        child: Column(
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
              "طريقة حساب المواقيت",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.textColorLight,
              ),
            ),
            Text(
              "اختر الهيئة المعتمدة في بلدك",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 12.sp,
                color: AppColors.lightColorLight,
              ),
            ),
            Gap(12.h),
            Expanded(
              child: BlocBuilder<PrayerTimesCubit, PrayerTimesStates>(
                builder: (context, state) {
                  if (state is PrayerTimesGetMethodsErrorState) {
                    return ErrorRetryWidget(onRetry: cubit.getMethods);
                  }
                  final methods = cubit.methods;
                  if (methods == null) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColorLight,
                      ),
                    );
                  }
                  return ListView.separated(
                    controller: scrollController,
                    itemCount: methods.length,
                    separatorBuilder: (context, index) => Gap(8.h),
                    itemBuilder: (context, index) {
                      final method = methods[index];
                      final isSelected = method.key == selectedMethod;
                      return InkWell(
                        onTap: () =>
                            setState(() => selectedMethod = method.key!),
                        borderRadius: BorderRadius.circular(20.r),
                        child: Container(
                          padding: EdgeInsets.all(14.r),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.shadowColorLight
                                : AppColors.cardColorLight,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.goldColorLight
                                  : AppColors.borderColorLight,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      PrayerMethods.nameOf(method.key ?? ""),
                                      style: TextStyle(
                                        fontFamily: AppFonts.cairoFont,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.textColorLight,
                                      ),
                                    ),
                                    Text(
                                      _subtitle(method),
                                      style: TextStyle(
                                        fontFamily: AppFonts.cairoFont,
                                        fontSize: 11.sp,
                                        color: AppColors.lightColorLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 22.r,
                                height: 22.r,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected
                                      ? AppColors.goldColorLight
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.goldColorLight
                                        : AppColors.borderColorLight,
                                    width: 2,
                                  ),
                                ),
                                child: isSelected
                                    ? Icon(
                                        Icons.check_rounded,
                                        size: 14.sp,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Gap(12.h),
            InkWell(
              onTap: () {
                cubit.changeMethod(selectedMethod);
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(20.r),
              child: Container(
                width: double.infinity,
                height: 52.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryColorLight,
                      const Color(0XFF1B6E47),
                      AppColors.goldColorLight,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  "تأكيد",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
