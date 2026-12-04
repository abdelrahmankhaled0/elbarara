import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/topics/data/models/quran_topic.dart';
import 'package:elbarara/feature/topics/presentation/widgets/topic_icon.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TopicCard extends StatelessWidget {
  const TopicCard({super.key, required this.topic, required this.onTap});
  final QuranTopic topic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18.r,
              backgroundColor: context.colors.gold.withValues(alpha: 0.15),
              child: Icon(
                topicIcon(topic.icon),
                size: 18.sp,
                color: context.colors.gold,
              ),
            ),
            Gap(10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Text(
                    "${toArabicDigits(topic.ayat.length.toString())} آيات",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
