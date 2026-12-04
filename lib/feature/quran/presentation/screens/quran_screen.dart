import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/juz_starts.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:elbarara/feature/quran/data/quran_reader_args.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_states.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_index_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_index_states.dart';
import 'package:elbarara/feature/quran/presentation/widgets/ayah_search_result_card.dart';
import 'package:elbarara/feature/quran/presentation/widgets/juz_card.dart';
import 'package:elbarara/feature/quran/presentation/widgets/quran_index_header.dart';
import 'package:elbarara/feature/quran/presentation/widgets/quran_mini_player.dart';
import 'package:elbarara/feature/quran/presentation/widgets/quran_search_field.dart';
import 'package:elbarara/feature/quran/presentation/widgets/reciter_card.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_card.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_download_button.dart';
import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:elbarara/feature/topics/presentation/widgets/topic_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuranScreen extends StatelessWidget {
  const new({super.key});

  // بنفتح المصحف، ولما المستخدم يرجع نحدّث "متابعة القراءة"
  Future<void> _openReader(BuildContext context, QuranReaderArgs args) async {
    final cubit = QuranIndexCubit.get(context);
    await AppNavigation.push(context, AppRoutes.quranReader, extra: args);
    cubit.refreshLastRead();
  }

  Future<void> _confirmDelete(BuildContext context, SurahInfo surah) async {
    final cubit = QuranIndexCubit.get(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          "حذف سورة ${surah.nameArabic ?? ""}؟",
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          "هتتمسح من الموبايل ومش هتشتغل من غير نت",
          style: TextStyle(fontFamily: AppFonts.cairoFont),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              "إلغاء",
              style: TextStyle(fontFamily: AppFonts.cairoFont),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              "حذف",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) await cubit.deleteSurahAudio(surah.number!);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = QuranIndexCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<QuranIndexCubit, QuranIndexStates>(
          listener: (context, state) {
            if (state is QuranIndexDownloadErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "تعذّر تحميل السورة، تأكد من الإنترنت",
                    style: TextStyle(fontFamily: AppFonts.cairoFont),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            final lastRead = cubit.lastRead;
            final readingMark = cubit.readingMark;
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                  child: Column(
                    children: [
                      QuranIndexHeader(
                        onContinueReading: lastRead == null
                            ? null
                            : () => _openReader(
                                context,
                                QuranReaderArgs.surah(
                                  lastRead.surah,
                                  initialAyah: lastRead.ayah,
                                ),
                              ),
                        readingMarkLabel: readingMark == null
                            ? null
                            : "سورة ${cubit.surahName(readingMark.surah)} · الآية ${toArabicDigits(readingMark.ayah.toString())}",
                        onOpenReadingMark: readingMark == null
                            ? null
                            : () => _openReader(
                                context,
                                QuranReaderArgs.surah(
                                  readingMark.surah,
                                  initialAyah: readingMark.ayah,
                                ),
                              ),
                        onOpenTadabbur: () async {
                          await AppNavigation.push(context, AppRoutes.tadabbur);
                          cubit.refreshLastRead();
                        },
                      ),
                      Gap(12.h),
                      QuranSearchField(
                        controller: cubit.searchController,
                        onChanged: (query) {
                          cubit.search(query);
                          if (cubit.currentTab != 0) cubit.changeTab(0);
                        },
                        onSubmitted: cubit.searchAyat,
                        onClear: cubit.clearSearch,
                      ),
                      Gap(12.h),
                      SegmentedTabs(
                        tabs: const ["السور", "الأجزاء", "القرّاء"],
                        currentIndex: cubit.currentTab,
                        onChanged: cubit.changeTab,
                      ),
                      Gap(12.h),
                    ],
                  ),
                ),
                Expanded(
                  child: switch (cubit.currentTab) {
                    0 => _buildSurahsTab(context, state),
                    1 => _buildJuzTab(context),
                    _ => _buildRecitersTab(context, state),
                  },
                ),
                const QuranMiniPlayer(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSurahsTab(BuildContext context, QuranIndexStates state) {
    final cubit = QuranIndexCubit.get(context);
    if (state is QuranIndexGetSurahsErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getSurahs);
    }
    if (cubit.surahs.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    final query = cubit.searchController.text.trim();
    final ayatResults = cubit.ayatResults;

    // بنسمع للمشغّل عشان زرار ▶ يبقى ⏸ للسورة اللي شغالة
    return BlocBuilder<QuranAudioCubit, QuranAudioStates>(
      builder: (context, audioState) {
        final audio = QuranAudioCubit.get(context);
        return ListView(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          children: [
            if (query.isNotEmpty) ...[
              // المواضيع بتتدور محليًا من غير تشكيل: "قلق" تطلع "السكينة والطمأنينة"
              _TopicMatches(query: query),
              // البحث في الآيات بيكلم الـ API فبنخليه بزرار
              _SearchAyatTile(
                query: query,
                isLoading: state is QuranIndexSearchAyatLoadingState,
                onTap: cubit.searchAyat,
              ),
              Gap(8.h),
            ],
            if (ayatResults != null) ...[
              _sectionTitle(context, "نتائج الآيات"),
              if (ayatResults.isEmpty)
                const EmptyMessage(
                  message: "مفيش نتائج. البحث في نص الآيات بيحتاج الكلمة بالتشكيل، أو جرّب كلمة بالإنجليزي",
                ),
              for (final result in ayatResults)
                AyahSearchResultCard(
                  surahName: cubit.surahName(result.surahNumber ?? 0),
                  ayah: result.ayah ?? 0,
                  text: result.arabic?.trim() ?? "",
                  onTap: () => _openReader(
                    context,
                    QuranReaderArgs.surah(
                      result.surahNumber!,
                      initialAyah: result.ayah,
                    ),
                  ),
                ),
              _sectionTitle(context, "السور"),
            ],
            if (cubit.filteredSurahs.isEmpty)
              const EmptyMessage(message: "مفيش سورة بالاسم ده"),
            for (final surah in cubit.filteredSurahs)
              SurahCard(
                surah: surah,
                isPlaying:
                    audio.currentSurah == surah.number &&
                    !audio.isAyahMode &&
                    audio.isPlaying,
                onTap: () =>
                    _openReader(context, QuranReaderArgs.surah(surah.number!)),
                onPlayTap: () =>
                    audio.playSurah(surah.number!, surah.nameArabic ?? ""),
                downloadButton: ListenableBuilder(
                  listenable: cubit.downloads,
                  builder: (context, _) => SurahDownloadButton(
                    isDownloaded: cubit.isSurahDownloaded(surah.number!),
                    progress: cubit.surahDownloadProgress(surah.number!),
                    onDownload: () => cubit.downloadSurah(surah.number!),
                    onCancel: () => cubit.cancelSurahDownload(surah.number!),
                    onDelete: () => _confirmDelete(context, surah),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildJuzTab(BuildContext context) {
    final cubit = QuranIndexCubit.get(context);
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      itemCount: juzStarts.length,
      itemBuilder: (context, index) {
        final start = juzStarts[index];
        return JuzCard(
          number: index + 1,
          startSurahName: cubit.surahName(start.surah),
          startAyah: start.ayah,
          onTap: () => _openReader(context, QuranReaderArgs.juz(index + 1)),
        );
      },
    );
  }

  Widget _buildRecitersTab(BuildContext context, QuranIndexStates state) {
    final cubit = QuranIndexCubit.get(context);
    if (state is QuranIndexGetRecitersErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getReciters);
    }
    final reciters = cubit.reciters;
    if (reciters == null) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    return ListView(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: Text(
            "اختار القارئ اللي هتسمع بصوته التلاوة",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              color: context.colors.muted,
            ),
          ),
        ),
        for (final reciter in reciters)
          ReciterCard(
            reciter: reciter,
            isSelected: reciter.id == cubit.selectedReciterId,
            onTap: () => cubit.selectReciter(reciter.id!),
          ),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 14.sp,
          fontWeight: FontWeight.w800,
          color: context.colors.text,
        ),
      ),
    );
  }
}

class _SearchAyatTile extends StatelessWidget {
  const _SearchAyatTile({
    required this.query,
    required this.isLoading,
    required this.onTap,
  });
  final String query;
  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.colors.tint,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Icon(Icons.manage_search_rounded, color: context.colors.primary),
            Gap(8.w),
            Expanded(
              child: Text(
                "ابحث في نص الآيات عن \"$query\"",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: context.colors.primary,
                ),
              ),
            ),
            if (isLoading)
              SizedBox(
                width: 16.r,
                height: 16.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: context.colors.primary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TopicMatches extends StatelessWidget {
  const _TopicMatches({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    final topics = Injection.getIt<TopicsRepo>().search(query);
    if (topics.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          for (final topic in topics.take(4))
            ActionChip(
              avatar: Icon(
                topicIcon(topic.icon),
                size: 16.sp,
                color: context.colors.gold,
              ),
              label: Text(
                "آيات عن ${topic.title}",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: context.colors.text,
                ),
              ),
              backgroundColor: context.colors.card,
              side: BorderSide(color: context.colors.border),
              onPressed: () => AppNavigation.push(
                context,
                AppRoutes.topicDetails,
                extra: topic.id,
              ),
            ),
        ],
      ),
    );
  }
}
