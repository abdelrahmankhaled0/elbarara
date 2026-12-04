import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/courses/data/repo/courses_repo.dart';
import 'package:elbarara/feature/courses/presentation/widgets/course_card.dart';
import 'package:elbarara/feature/courses/presentation/widgets/open_link.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ScholarScreen extends StatefulWidget {
  const ScholarScreen({super.key, required this.scholarId});
  final String scholarId;

  @override
  State<ScholarScreen> createState() => _ScholarScreenState();
}

class _ScholarScreenState extends State<ScholarScreen> {
  final CoursesRepo _repo = Injection.getIt<CoursesRepo>();

  @override
  Widget build(BuildContext context) {
    final scholar = _repo.scholarById(widget.scholarId);
    if (scholar == null) {
      return const Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              AppHeader(title: "الشيخ"),
              Expanded(child: EmptyMessage(message: "الشيخ ده مش موجود")),
            ],
          ),
        ),
      );
    }
    final courses = _repo.coursesOf(scholarId: scholar.id);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(title: scholar.name, subtitle: scholar.title),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                children: [
                  if (scholar.bio.isNotEmpty)
                    Text(
                      scholar.bio,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 13.sp,
                        height: 1.8,
                        color: context.colors.text,
                      ),
                    ),
                  if (scholar.channelUrl != null) ...[
                    Gap(8.h),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: OutlinedButton.icon(
                        onPressed: () => openLink(context, scholar.channelUrl!),
                        icon: const Icon(Icons.open_in_new_rounded),
                        label: Text(
                          "قناة الشيخ",
                          style: TextStyle(fontFamily: AppFonts.cairoFont),
                        ),
                      ),
                    ),
                  ],
                  Gap(16.h),
                  Text(
                    "الكورسات",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Gap(8.h),
                  if (courses.isEmpty)
                    const EmptyMessage(message: "لسه مفيش كورسات للشيخ هنا")
                  else
                    for (final course in courses)
                      CourseCard(
                        course: course,
                        scholarName: "",
                        categoryTitle: _repo.categoryTitle(course.category),
                        progress: _repo.progressOf(course),
                        onTap: () async {
                          await AppNavigation.push(
                            context,
                            AppRoutes.courseDetails,
                            extra: course.id,
                          );
                          if (mounted) setState(() {});
                        },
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
