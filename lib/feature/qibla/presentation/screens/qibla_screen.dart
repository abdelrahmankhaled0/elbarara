import 'dart:async';
import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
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
import 'package:flutter/services.dart';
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
            AppHeader(
              title: "اتجاه القبلة",
              subtitle: QiblaCubit.get(context).cityName,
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
                        color: context.colors.primary,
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

class _QiblaBody extends StatefulWidget {
  const _QiblaBody({required this.data});
  final QiblaData data;

  @override
  State<_QiblaBody> createState() => _QiblaBodyState();
}

class _QiblaBodyState extends State<_QiblaBody> {
  StreamSubscription<CompassEvent>? _subscription;
  bool _hasSensor = !kIsWeb;
  bool _hasReading = false;
  // متوسط الاتجاه (sin/cos) عشان الإبرة متترعشش ومتقفزش عند ٣٥٩ → ٠
  double _sin = 0;
  double _cos = 1;
  double? _accuracy;
  double _declination = 0;
  bool _wasAligned = false;

  @override
  void initState() {
    super.initState();
    QiblaCubit.get(context).getMagneticDeclination().then((value) {
      if (mounted) setState(() => _declination = value);
    });
    final stream = kIsWeb ? null : FlutterCompass.events;
    if (stream == null) {
      _hasSensor = false;
      return;
    }
    _subscription = stream.listen(
      _onCompassEvent,
      onError: (_) => setState(() => _hasSensor = false),
    );
  }

  void _onCompassEvent(CompassEvent event) {
    final heading = event.heading;
    if (heading == null) return;
    final radians = heading * math.pi / 180;
    // أول قراءة بناخدها زي ما هي، وبعد كده بننعّم التغيير
    const smoothing = 0.25;
    if (!_hasReading) {
      _sin = math.sin(radians);
      _cos = math.cos(radians);
    } else {
      _sin += (math.sin(radians) - _sin) * smoothing;
      _cos += (math.cos(radians) - _cos) * smoothing;
    }
    setState(() {
      _hasReading = true;
      _accuracy = event.accuracy;
    });
  }

  // اتجاه الموبايل من الشمال الحقيقي
  double get _heading =>
      (math.atan2(_sin, _cos) * 180 / math.pi + _declination + 360) % 360;

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final qibla = data.qiblaDirection ?? 0;
    final degrees = toArabicDigits(qibla.round().toString());
    final hasSensor = _hasSensor && _hasReading;
    final heading = hasSensor ? _heading : 0.0;
    // الفرق بين اتجاه الموبايل والقبلة (من -180 لـ 180)
    final difference = ((qibla - heading + 540) % 360) - 180;
    final isAligned = hasSensor && difference.abs() < 5;
    // هزّة خفيفة أول ما يظبط
    if (isAligned && !_wasAligned) HapticFeedback.mediumImpact();
    _wasAligned = isAligned;
    // Android بيبلّغ إن الحساس محتاج معايرة (دقة ضعيفة أو غير موثوقة)
    final needsCalibration =
        hasSensor && (_accuracy == null || _accuracy! >= 45);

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
              color: context.colors.primary,
            ),
          ),
          Text(
            "${compassBearingName(data.compassBearing)} · $degrees درجة من الشمال",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              color: context.colors.muted,
            ),
          ),
          Gap(28.h),
          QiblaCompass(
            heading: heading,
            qiblaDirection: qibla,
            isAligned: isAligned,
          ),
          Gap(24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: isAligned
                  ? context.colors.tint
                  : context.colors.gold.withValues(alpha: 0.12),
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
                      ? context.colors.primary
                      : context.colors.gold,
                ),
                Gap(8.w),
                Text(
                  !hasSensor
                      ? "البوصلة غير متاحة على هذا الجهاز"
                      : isAligned
                      ? "تم ضبط اتجاه القبلة"
                      : difference > 0
                      ? "لف الموبايل يمين حتى تصل الكعبة للسهم"
                      : "لف الموبايل شمال حتى تصل الكعبة للسهم",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.primary,
                  ),
                ),
              ],
            ),
          ),
          if (needsCalibration) ...[Gap(12.h), const _CalibrationHint()],
          Gap(20.h),
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.colors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: context.colors.tint,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.location_on_outlined,
                    color: context.colors.primary,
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
                        color: context.colors.muted,
                      ),
                    ),
                    Text(
                      "${toArabicDigits(NumberFormat('#,###').format(data.distanceKm ?? 0))} كم",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.text,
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
                    color: context.colors.muted,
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
              color: context.colors.muted,
            ),
          ),
          Gap(16.h),
        ],
      ),
    );
  }
}

// بتظهر لما Android يقول إن البوصلة محتاجة معايرة
class _CalibrationHint extends StatelessWidget {
  const _CalibrationHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: context.colors.gold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(Icons.all_inclusive_rounded, color: context.colors.gold),
          Gap(10.w),
          Expanded(
            child: Text(
              "البوصلة محتاجة معايرة: حرّك الموبايل في الهوا على شكل رقم ٨ كذا مرة، وبعدين حطّه مفرود",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: context.colors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
