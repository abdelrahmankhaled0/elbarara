import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/mark_ayah_sheet.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:elbarara/feature/topics/presentation/widgets/topic_icon.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/feature/why/presentation/widgets/why_link.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// تاب "تدبّر" في تفاصيل الآية:
// المواضيع اللي الآية فيها + أسئلة تساعدك تتدبر، وكل سؤال تقدر تكتب إجابته
class TadabburTab extends StatelessWidget {
  const TadabburTab({
    super.key,
    required this.surah,
    required this.ayah,
    required this.surahName,
    required this.ayahText,
  });
  final int surah;
  final int ayah;
  final String surahName;
  final String ayahText;

  @override
  Widget build(BuildContext context) {
    final repo = Injection.getIt<TopicsRepo>();
    final topics = repo.topicsOf(surah, ayah);
    final title = TextStyle(
      fontFamily: AppFonts.cairoFont,
      fontSize: 13.sp,
      fontWeight: FontWeight.w800,
      color: context.colors.text,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (topics.isNotEmpty) ...[
          Text("الآية دي من موضوع", style: title),
          Gap(6.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final topic in topics)
                ActionChip(
                  avatar: Icon(
                    topicIcon(topic.icon),
                    size: 16.sp,
                    color: context.colors.gold,
                  ),
                  label: Text(
                    topic.title,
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
          Gap(14.h),
        ],
        Text("اسأل نفسك", style: title),
        Gap(6.h),
        for (final question in repo.questions)
          Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.fromLTRB(12.w, 10.h, 6.w, 10.h),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.colors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question.question,
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                          color: context.colors.text,
                        ),
                      ),
                      if (question.hint.isNotEmpty)
                        Text(
                          question.hint,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            height: 1.6,
                            color: context.colors.muted,
                          ),
                        ),
                    ],
                  ),
                ),
                // الإجابة بتتحفظ كملاحظة تدبر على الآية (في "تدبراتي")
                TextButton(
                  onPressed: () => showMarkAyahSheet(
                    context,
                    surah: surah,
                    ayah: ayah,
                    surahName: surahName,
                    ayahText: ayahText,
                    suggestedTag: topics.firstOrNull?.title,
                    initialNote: "${question.question}\n",
                  ),
                  child: Text(
                    "اكتب",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontWeight: FontWeight.w800,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const Center(
          child: WhyLink(
            label: "ليه أتدبر القرآن؟",
            articleId: WhyRepo.tadabburId,
          ),
        ),
      ],
    );
  }
}
