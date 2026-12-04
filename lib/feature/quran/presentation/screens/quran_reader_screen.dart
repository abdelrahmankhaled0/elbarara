import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/quran/data/models/reader_surah_group.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_states.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_reader_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_reader_states.dart';
import 'package:elbarara/feature/quran/presentation/widgets/ayah_details_sheet.dart';
import 'package:elbarara/feature/quran/presentation/widgets/mushaf_view.dart';
import 'package:elbarara/feature/quran/presentation/widgets/quran_mini_player.dart';
import 'package:elbarara/feature/quran/presentation/widgets/study_ayah_card.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_banner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuranReaderScreen extends StatefulWidget {
  const QuranReaderScreen({super.key});

  @override
  State<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends State<QuranReaderScreen> {
  // keys للآيات عشان نقدر نعمل scroll لآية معيّنة
  final Map<String, GlobalKey> _keys = {};

  GlobalKey _keyOf(int surah, int ayah) =>
      _keys.putIfAbsent("$surah:$ayah", () => GlobalKey());

  // في وضع المصحف الـ key بيبقى على أول آية في القطعة (كل ١٠ آيات)
  GlobalKey? _targetKey(int surah, int ayah) {
    final cubit = QuranReaderCubit.get(context);
    final group = cubit.groups.where((g) => g.surah == surah).firstOrNull;
    if (group == null) return null;
    final index = group.verses.indexWhere((v) => v.ayah == ayah);
    if (index == -1) return null;
    if (cubit.currentMode == 1) return _keyOf(surah, ayah);
    final chunkStart = (index ~/ MushafView.chunkSize) * MushafView.chunkSize;
    return _keyOf(surah, group.verses[chunkStart].ayah ?? 0);
  }

  void _scrollTo(int surah, int ayah) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final targetContext = _targetKey(surah, ayah)?.currentContext;
      if (targetContext == null) return;
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 400),
        alignment: 0.2,
      );
    });
  }

  // الآية الملوّنة: اللي بتتقري دلوقتي، وإلا اللي المستخدم داس عليها
  int? _highlightOf(int surah) {
    final audio = QuranAudioCubit.get(context);
    if (audio.isAyahMode && audio.currentSurah == surah) {
      return audio.currentAyah;
    }
    final selected = QuranReaderCubit.get(context).selectedAyah;
    return selected?.surah == surah ? selected?.ayah : null;
  }

  Future<void> _openAyah(ReaderSurahGroup group, QuranVerse verse) async {
    final cubit = QuranReaderCubit.get(context);
    cubit.selectAyah(group.surah, verse.ayah ?? 1);
    await showAyahDetailsSheet(
      context,
      surah: group.surah,
      ayah: verse.ayah ?? 1,
      surahName: group.name,
      ayahText: verse.arabic?.trim() ?? "",
    );
    // ممكن يكون حط "وقفت هنا" أو علّمها للتدبر
    cubit.refreshMarks();
  }

  void _playFrom(ReaderSurahGroup group, int ayah) {
    QuranAudioCubit.get(context)
        .playAyahs(group.surah, group.name, startAyah: ayah);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = QuranReaderCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<QuranReaderCubit, QuranReaderStates>(
              listener: (context, state) {
                // أول ما الآيات تحمّل نروح للآية اللي جايين لها
                final initialAyah = cubit.args.initialAyah;
                if (state is QuranReaderSuccessState && initialAyah != null) {
                  _scrollTo(cubit.args.surah!, initialAyah);
                }
              },
            ),
            BlocListener<QuranAudioCubit, QuranAudioStates>(
              listener: (context, state) {
                // الشاشة بتتابع الآية اللي بتتقري
                final audio = QuranAudioCubit.get(context);
                if (state is QuranAudioAyahChangedState &&
                    audio.currentSurah != null &&
                    audio.currentAyah != null) {
                  _scrollTo(audio.currentSurah!, audio.currentAyah!);
                }
              },
            ),
          ],
          child: BlocBuilder<QuranReaderCubit, QuranReaderStates>(
            builder: (context, state) {
              return Column(
                children: [
                  AppHeader(
                    title: cubit.title,
                    subtitle: cubit.groups.isEmpty ? null : cubit.subtitle,
                    // السماعة بتشغّل السورة آية آية (للسورة بس مش للجزء)
                    trailing: cubit.isJuz || cubit.groups.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () => _playFrom(
                              cubit.groups.first,
                              cubit.selectedAyah?.ayah ?? 1,
                            ),
                            icon: Icon(
                              Icons.headphones_rounded,
                              color: context.colors.primary,
                            ),
                          ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: SegmentedTabs(
                      tabs: const ["وضع المصحف", "وضع الدراسة"],
                      currentIndex: cubit.currentMode,
                      onChanged: cubit.changeMode,
                    ),
                  ),
                  Gap(12.h),
                  Expanded(child: _buildBody(state)),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: const SafeArea(child: QuranMiniPlayer()),
    );
  }

  Widget _buildBody(QuranReaderStates state) {
    final cubit = QuranReaderCubit.get(context);
    if (state is QuranReaderErrorState) {
      return ErrorRetryWidget(onRetry: cubit.load);
    }
    if (cubit.groups.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    // بنعيد الرسم لما الآية اللي بتتقري تتغير عشان تتلوّن
    return BlocBuilder<QuranAudioCubit, QuranAudioStates>(
      buildWhen: (previous, current) =>
          current is QuranAudioAyahChangedState ||
          current is QuranAudioStoppedState,
      builder: (context, audioState) {
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          child: cubit.currentMode == 0
              ? MushafView(
                  groups: cubit.groups,
                  highlightOf: _highlightOf,
                  readingMarkOf: cubit.readingMarkOf,
                  onAyahTap: _openAyah,
                  chunkKeyOf: _keyOf,
                )
              : Column(
                  children: [
                    for (final group in cubit.groups) ...[
                      if (group.verses.first.ayah == 1)
                        SurahBanner(
                          name: group.name,
                          showBismillah: group.showBismillah,
                        ),
                      for (final verse in group.verses)
                        StudyAyahCard(
                          key: _keyOf(group.surah, verse.ayah ?? 0),
                          verse: verse,
                          surahName: group.name,
                          isHighlighted:
                              _highlightOf(group.surah) == verse.ayah,
                          isReadingMark:
                              cubit.readingMarkOf(group.surah) == verse.ayah,
                          isTadabburMarked: cubit.isTadabburMarked(
                            group.surah,
                            verse.ayah ?? 0,
                          ),
                          onPlay: () => QuranAudioCubit.get(context).playAyahs(
                            group.surah,
                            group.name,
                            startAyah: verse.ayah ?? 1,
                            onlyOneAyah: true,
                          ),
                          onDetails: () => _openAyah(group, verse),
                        ),
                    ],
                  ],
                ),
        );
      },
    );
  }
}
