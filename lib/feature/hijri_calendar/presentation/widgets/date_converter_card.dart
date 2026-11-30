import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_cubit.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_states.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class DateConverterCard extends StatelessWidget {
  const DateConverterCard({super.key, required this.state});
  final HijriCalendarStates state;

  Widget _field(
    BuildContext context,
    TextEditingController controller,
    String hint,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: context.colors.border),
        ),
        child: TextField(
          controller: controller,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: context.colors.text,
          ),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              color: context.colors.muted,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = HijriCalendarCubit.get(context);
    final isToHijri = cubit.converterMode == 0;
    final isLoading = state is HijriCalendarConvertLoadingState;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "محوّل التاريخ",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.text,
                  ),
                ),
              ),
              InkWell(
                onTap: cubit.toggleConverterMode,
                borderRadius: BorderRadius.circular(14.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.tint,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Text(
                    isToHijri ? "ميلادي ⇄ هجري" : "هجري ⇄ ميلادي",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Gap(12.h),
          Row(
            children: [
              _field(context, cubit.dayController, "اليوم"),
              Gap(8.w),
              _field(context, cubit.monthController, "الشهر"),
              Gap(8.w),
              _field(context, cubit.yearController, "السنة"),
            ],
          ),
          Gap(12.h),
          InkWell(
            onTap: isLoading ? null : cubit.convert,
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: isLoading
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.colors.gold,
                      ),
                    )
                  : Text(
                      state is HijriCalendarConvertErrorState
                          ? "تاريخ غير صحيح، راجع الأرقام"
                          : cubit.convertResult != null
                          ? "← ${toArabicDigits(cubit.convertResult!)}"
                          : "حوّل التاريخ",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.gold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
