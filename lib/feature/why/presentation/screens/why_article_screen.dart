import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// مقال "ليه؟" واحد: مقدمة + نقاط + أدلة من القرآن والسنة + خطوة عملية
class WhyArticleScreen extends StatelessWidget {
  const WhyArticleScreen({super.key, required this.articleId});
  final String articleId;

  @override
  Widget build(BuildContext context) {
    final article = Injection.getIt<WhyRepo>().byId(articleId);
    final body = TextStyle(
      fontFamily: AppFonts.cairoFont,
      fontSize: 14.sp,
      height: 1.8,
      color: context.colors.text,
    );
    Widget sectionTitle(String text, IconData icon) => Padding(
      padding: EdgeInsets.only(top: 18.h, bottom: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: context.colors.gold),
          Gap(6.w),
          Text(
            text,
            style: body.copyWith(
              fontWeight: FontWeight.w800,
              color: context.colors.gold,
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: "ليه؟",
              trailing: article == null
                  ? null
                  : IconButton(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(
                            text: [
                              article.title,
                              article.intro,
                              ...article.points.map((point) => "• $point"),
                              ...article.evidence.map(
                                (item) => "${item.text} [${item.ref}]",
                              ),
                            ].join("\n"),
                          ),
                        );
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                "تم النسخ",
                                style: TextStyle(
                                  fontFamily: AppFonts.cairoFont,
                                ),
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                      },
                      icon: Icon(
                        Icons.copy_rounded,
                        color: context.colors.primary,
                      ),
                    ),
            ),
            Expanded(
              child: article == null
                  ? const EmptyMessage(message: "المحتوى مش متاح دلوقتي")
                  : SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            article.title,
                            style: body.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                              height: 1.5,
                            ),
                          ),
                          Gap(8.h),
                          Text(
                            article.intro,
                            style: body.copyWith(color: context.colors.muted),
                          ),
                          sectionTitle(
                            "ليه ده مهم؟",
                            Icons.lightbulb_outline_rounded,
                          ),
                          for (final point in article.points)
                            Padding(
                              padding: EdgeInsets.only(bottom: 6.h),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 9.h),
                                    child: Icon(
                                      Icons.circle,
                                      size: 6.sp,
                                      color: context.colors.gold,
                                    ),
                                  ),
                                  Gap(8.w),
                                  Expanded(child: Text(point, style: body)),
                                ],
                              ),
                            ),
                          if (article.evidence.isNotEmpty) ...[
                            sectionTitle(
                              "من القرآن والسنة",
                              Icons.menu_book_outlined,
                            ),
                            for (final item in article.evidence)
                              Container(
                                margin: EdgeInsets.only(bottom: 8.h),
                                padding: EdgeInsets.all(14.r),
                                decoration: BoxDecoration(
                                  color: context.colors.tint,
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      item.text,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: AppFonts.amiriFont,
                                        fontSize: 19.sp,
                                        height: 1.9,
                                        color: context.colors.text,
                                      ),
                                    ),
                                    Gap(4.h),
                                    Text(
                                      item.ref,
                                      style: body.copyWith(
                                        fontSize: 11.sp,
                                        color: context.colors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                          if (article.action.isNotEmpty) ...[
                            sectionTitle(
                              "خطوة عملية",
                              Icons.check_circle_outline_rounded,
                            ),
                            Container(
                              padding: EdgeInsets.all(14.r),
                              decoration: BoxDecoration(
                                color: context.colors.card,
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(color: context.colors.gold),
                              ),
                              child: Text(article.action, style: body),
                            ),
                          ],
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
