import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/courses/data/models/course.dart';
import 'package:elbarara/feature/courses/data/repo/courses_repo.dart';
import 'package:elbarara/feature/courses/presentation/widgets/course_card.dart';
import 'package:elbarara/feature/courses/presentation/widgets/open_link.dart';
import 'package:elbarara/feature/courses/presentation/widgets/scholar_tile.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// تفاصيل الكورس: الدروس، وعلامة "خلصته" لكل درس، وزرار "كمّل"
class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key, required this.courseId});
  final String courseId;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  final CoursesRepo _repo = Injection.getIt<CoursesRepo>();

  Future<void> _toggle(Course course, int index, bool done) async {
    await _repo.setLessonDone(course.id, index, done);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final course = _repo.courseById(widget.courseId);
    if (course == null) {
      return const Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              AppHeader(title: "الكورس"),
              Expanded(child: EmptyMessage(message: "الكورس ده مش موجود")),
            ],
          ),
        ),
      );
    }
    final scholar = _repo.scholarById(course.scholarId);
    final done = _repo.doneLessons(course.id);
    final next = _repo.nextLessonIndex(course);
    final subtitle = [
      _repo.categoryTitle(course.category),
      course.level,
    ].where((part) => part.isNotEmpty).join(" · ");

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: course.title,
              subtitle: subtitle.isEmpty ? null : subtitle,
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                children: [
                  if (scholar != null)
                    ScholarTile(
                      scholar: scholar,
                      subtitle: scholar.title,
                      onTap: () => AppNavigation.push(
                        context,
                        AppRoutes.scholar,
                        extra: scholar.id,
                      ),
                    ),
                  if (course.description.isNotEmpty) ...[
                    Text(
                      course.description,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 13.sp,
                        height: 1.8,
                        color: context.colors.text,
                      ),
                    ),
                    Gap(12.h),
                  ],
                  CourseProgressBar(progress: _repo.progressOf(course)),
                  Gap(12.h),
                  if (next != null)
                    FilledButton.icon(
                      onPressed: () =>
                          openLink(context, course.lessons[next].url),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(
                        next == 0
                            ? "ابدأ الكورس"
                            : "كمّل: الدرس ${toArabicDigits((next + 1).toString())}",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    )
                  else
                    Text(
                      "خلّصت الكورس، ربنا يتقبّل وينفع بيه 🤍",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontWeight: FontWeight.w800,
                        color: context.colors.primary,
                      ),
                    ),
                  Gap(16.h),
                  for (var i = 0; i < course.lessons.length; i++)
                    _LessonTile(
                      number: i + 1,
                      lesson: course.lessons[i],
                      done: done.contains(i),
                      onOpen: () => openLink(context, course.lessons[i].url),
                      onDoneChanged: (value) => _toggle(course, i, value),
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

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.number,
    required this.lesson,
    required this.done,
    required this.onOpen,
    required this.onDoneChanged,
  });
  final int number;
  final Lesson lesson;
  final bool done;
  final VoidCallback onOpen;
  final ValueChanged<bool> onDoneChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Checkbox(
            value: done,
            activeColor: context.colors.primary,
            onChanged: (value) => onDoneChanged(value ?? false),
          ),
          Expanded(
            child: InkWell(
              onTap: onOpen,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Text(
                  "${toArabicDigits(number.toString())}. ${lesson.title}",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: done ? context.colors.muted : context.colors.text,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onOpen,
            tooltip: "افتح الدرس",
            icon: Icon(Icons.play_circle_outline, color: context.colors.gold),
          ),
        ],
      ),
    );
  }
}
