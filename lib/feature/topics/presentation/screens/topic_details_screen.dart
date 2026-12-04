import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/quran_reader_args.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/mark_ayah_sheet.dart';
import 'package:elbarara/feature/topics/data/models/quran_topic.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// آيات موضوع واحد: تفتح الآية في المصحف أو تعلّمها للتدبر
class TopicDetailsScreen extends StatefulWidget {
  const TopicDetailsScreen({super.key, required this.topicId});
  final String topicId;

  @override
  State<TopicDetailsScreen> createState() => _TopicDetailsScreenState();
}

class _TopicDetailsScreenState extends State<TopicDetailsScreen> {
  final TadabburRepo _tadabburRepo = Injection.getIt<TadabburRepo>();

  Future<void> _mark(QuranTopic topic, TopicAyah item) async {
    final changed = await showMarkAyahSheet(
      context,
      surah: item.surah,
      ayah: item.ayah,
      surahName: item.surahName,
      ayahText: item.text,
      suggestedTag: topic.title,
    );
    if (changed && mounted) setState(() {});
  }

  Future<void> _open(TopicAyah item) async {
    await AppNavigation.push(
      context,
      AppRoutes.quranReader,
      extra: QuranReaderArgs.surah(item.surah, initialAyah: item.ayah),
    );
    // ممكن يكون علّمها من جوّه المصحف
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final topic = Injection.getIt<TopicsRepo>().byId(widget.topicId);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: topic?.title ?? "",
              subtitle: topic == null
                  ? null
                  : "${toArabicDigits(topic.ayat.length.toString())} آيات",
            ),
            Expanded(
              child: topic == null
                  ? const EmptyMessage(message: "الموضوع مش موجود")
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                      itemCount: topic.ayat.length,
                      separatorBuilder: (_, _) => Gap(10.h),
                      itemBuilder: (context, index) {
                        final item = topic.ayat[index];
                        return _TopicAyahCard(
                          item: item,
                          isMarked: _tadabburRepo.isMarked(
                            item.surah,
                            item.ayah,
                          ),
                          onOpen: () => _open(item),
                          onMark: () => _mark(topic, item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopicAyahCard extends StatelessWidget {
  const _TopicAyahCard({
    required this.item,
    required this.isMarked,
    required this.onOpen,
    required this.onMark,
  });
  final TopicAyah item;
  final bool isMarked;
  final VoidCallback onOpen;
  final VoidCallback onMark;

  @override
  Widget build(BuildContext context) {
    final reference =
        "سورة ${item.surahName} · الآية ${toArabicDigits(item.ayah.toString())}";
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              item.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.amiriFont,
                fontSize: 19.sp,
                height: 2,
                color: context.colors.text,
              ),
            ),
            Divider(color: context.colors.border, height: 16.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    reference,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.primary,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: "علّم للتدبر",
                  visualDensity: VisualDensity.compact,
                  onPressed: onMark,
                  icon: Icon(
                    isMarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_add_outlined,
                    size: 20.sp,
                    color: isMarked
                        ? context.colors.gold
                        : context.colors.muted,
                  ),
                ),
                IconButton(
                  tooltip: "نسخ",
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: "${item.text}\n[$reference]"),
                    );
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            "تم النسخ",
                            style: TextStyle(fontFamily: AppFonts.cairoFont),
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                  },
                  icon: Icon(
                    Icons.copy_rounded,
                    size: 18.sp,
                    color: context.colors.muted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
