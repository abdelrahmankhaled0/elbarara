import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// "ليه؟": أسئلة بتشرح الحكمة من العبادات والأعمال
// مفيهاش Cubit لأن المحتوى ثابت ومتحمّل من أول الأبلكيشن
class WhyListScreen extends StatelessWidget {
  const WhyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final articles = Injection.getIt<WhyRepo>().articles;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: "ليه؟", subtitle: "اعرف الحكمة قبل العمل"),
            Expanded(
              child: articles.isEmpty
                  ? const EmptyMessage(message: "المحتوى مش متاح دلوقتي")
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                      itemCount: articles.length,
                      separatorBuilder: (_, _) => Gap(10.h),
                      itemBuilder: (context, index) {
                        final article = articles[index];
                        return InkWell(
                          onTap: () => AppNavigation.push(
                            context,
                            AppRoutes.whyArticle,
                            extra: article.id,
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                          child: Container(
                            padding: EdgeInsets.all(14.r),
                            decoration: BoxDecoration(
                              color: context.colors.card,
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(color: context.colors.border),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 18.r,
                                  backgroundColor: context.colors.gold
                                      .withValues(alpha: 0.15),
                                  child: Text(
                                    "؟",
                                    style: TextStyle(
                                      fontFamily: AppFonts.cairoFont,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 16.sp,
                                      color: context.colors.gold,
                                    ),
                                  ),
                                ),
                                Gap(12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        article.title,
                                        style: TextStyle(
                                          fontFamily: AppFonts.cairoFont,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w800,
                                          color: context.colors.text,
                                        ),
                                      ),
                                      Text(
                                        article.intro,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: AppFonts.cairoFont,
                                          fontSize: 12.sp,
                                          height: 1.6,
                                          color: context.colors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_left_rounded,
                                  color: context.colors.muted,
                                ),
                              ],
                            ),
                          ),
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
