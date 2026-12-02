import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// المشغّل الصغير اللي بيظهر تحت لما تلاوة تكون شغالة
class QuranMiniPlayer extends StatelessWidget {
  const QuranMiniPlayer({super.key});

  String _format(Duration duration) {
    String two(int n) => n.toString().padLeft(2, '0');
    return toArabicDigits(
      "${two(duration.inMinutes)}:${two(duration.inSeconds.remainder(60))}",
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuranAudioCubit, QuranAudioStates>(
      listener: (context, state) {
        if (state is QuranAudioErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "تعذّر تشغيل التلاوة، تأكد من الإنترنت",
                style: TextStyle(fontFamily: AppFonts.cairoFont),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = QuranAudioCubit.get(context);
        if (!cubit.isActive) return const SizedBox.shrink();
        final isLoading = state is QuranAudioLoadingState;
        final name = cubit.currentSurahName ?? "";
        final reciter = cubit.reciterName ?? "";

        return Container(
          margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 8.h),
          padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 8.h),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
              begin: AlignmentGeometry.topRight,
              end: AlignmentGeometry.bottomLeft,
            ),
            image: AppTheme.greenCardPattern,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 40.r,
                    height: 40.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: context.colors.gold),
                    ),
                    // أول حرف من اسم القارئ زي التصميم
                    child: Text(
                      reciter.isEmpty ? "" : reciter.characters.first,
                      style: TextStyle(
                        fontFamily: AppFonts.amiriFont,
                        fontSize: 18.sp,
                        color: context.colors.gold,
                      ),
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cubit.currentAyah != null
                              ? "سورة $name · الآية ${toArabicDigits(cubit.currentAyah.toString())}"
                              : "سورة $name",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: context.colors.onCard,
                          ),
                        ),
                        Text(
                          reciter,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            color: context.colors.onCard.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // في الـ RTL: السورة اللي قبلها يمين وبعدها شمال زرار التشغيل
                  _SkipButton(
                    icon: Icons.skip_next_rounded,
                    onTap: isLoading || !cubit.hasPreviousSurah
                        ? null
                        : cubit.skipToPreviousSurah,
                  ),
                  GestureDetector(
                    onTap: isLoading ? null : cubit.togglePlayPause,
                    child: Container(
                      width: 38.r,
                      height: 38.r,
                      decoration: BoxDecoration(
                        color: context.colors.gold,
                        shape: BoxShape.circle,
                      ),
                      child: isLoading
                          ? Padding(
                              padding: EdgeInsets.all(10.r),
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              cubit.isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: context.colors.primary,
                            ),
                    ),
                  ),
                  _SkipButton(
                    icon: Icons.skip_previous_rounded,
                    onTap: isLoading || !cubit.hasNextSurah
                        ? null
                        : cubit.skipToNextSurah,
                  ),
                  IconButton(
                    onPressed: cubit.stop,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18.sp,
                      color: context.colors.onCard,
                    ),
                  ),
                ],
              ),
              // شريط التقدّم بيتحدّث من الـ stream مباشرة من غير ما نعمل emit كل ثانية
              StreamBuilder<Duration?>(
                stream: cubit.durationStream,
                builder: (context, durationSnapshot) {
                  final duration = durationSnapshot.data ?? Duration.zero;
                  return StreamBuilder<Duration>(
                    stream: cubit.positionStream,
                    builder: (context, positionSnapshot) {
                      var position = positionSnapshot.data ?? Duration.zero;
                      if (position > duration) position = duration;
                      return Row(
                        children: [
                          Text(
                            _format(position),
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              fontSize: 10.sp,
                              color: context.colors.onCard,
                            ),
                          ),
                          Expanded(
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                trackHeight: 3,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6,
                                ),
                                overlayShape: SliderComponentShape.noOverlay,
                              ),
                              child: Slider(
                                value: position.inMilliseconds.toDouble(),
                                max: duration.inMilliseconds.toDouble().clamp(
                                  1,
                                  double.infinity,
                                ),
                                activeColor: context.colors.gold,
                                inactiveColor: Colors.white.withValues(
                                  alpha: 0.2,
                                ),
                                onChanged: (value) => cubit.seek(
                                  Duration(milliseconds: value.round()),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            _format(duration),
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              fontSize: 10.sp,
                              color: context.colors.onCard,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
      icon: Icon(
        icon,
        size: 24.sp,
        color: context.colors.onCard.withValues(
          alpha: onTap == null ? 0.35 : 1,
        ),
      ),
    );
  }
}
