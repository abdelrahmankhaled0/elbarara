import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/courses/data/repo/courses_repo.dart';
import 'package:elbarara/feature/courses/presentation/widgets/course_card.dart';
import 'package:elbarara/feature/courses/presentation/widgets/scholar_tile.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// "دروس وكورسات": الكورسات والمشايخ من ملف على GitHub
class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final CoursesRepo _repo = Injection.getIt<CoursesRepo>();
  int _tab = 0;
  String? _category;

  @override
  void initState() {
    super.initState();
    // بنجيب آخر نسخة في الخلفية، والشاشة بتعرض المحفوظ لحد ما توصل
    _refresh();
  }

  Future<void> _refresh() async {
    final updated = await _repo.refresh();
    if (updated && mounted) setState(() {});
  }

  Future<void> _open(String route, String id) async {
    await AppNavigation.push(context, route, extra: id);
    // التقدّم ممكن يكون اتغير جوّه الكورس
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(
              title: "دروس وكورسات",
              subtitle: "اتعلّم مع مشايخ موثوقين وتابع تقدّمك",
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SegmentedTabs(
                tabs: const ["الكورسات", "المشايخ"],
                currentIndex: _tab,
                onChanged: (index) => setState(() => _tab = index),
              ),
            ),
            Gap(12.h),
            Expanded(
              child: RefreshIndicator(
                color: context.colors.primary,
                onRefresh: _refresh,
                child: _tab == 0 ? _buildCourses() : _buildScholars(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourses() {
    final usedCategories = _repo.courses.map((c) => c.category).toSet();
    final categories = _repo.categories
        .where((c) => usedCategories.contains(c.id))
        .toList();
    final courses = _repo.coursesOf(category: _category);
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
      children: [
        if (categories.length > 1) ...[
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _chip("الكل", _category == null, () => _category = null),
              for (final category in categories)
                _chip(
                  category.title,
                  _category == category.id,
                  () => _category = category.id,
                ),
            ],
          ),
          Gap(12.h),
        ],
        if (courses.isEmpty)
          const EmptyMessage(message: "لسه مفيش كورسات هنا، قريب إن شاء الله")
        else
          for (final course in courses)
            CourseCard(
              course: course,
              scholarName: _repo.scholarById(course.scholarId)?.name ?? "",
              categoryTitle: _repo.categoryTitle(course.category),
              progress: _repo.progressOf(course),
              onTap: () => _open(AppRoutes.courseDetails, course.id),
            ),
      ],
    );
  }

  Widget _chip(String label, bool selected, VoidCallback select) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
          color: selected ? Colors.white : context.colors.text,
        ),
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: context.colors.primary,
      backgroundColor: context.colors.card,
      side: BorderSide(color: context.colors.border),
      onSelected: (_) => setState(select),
    );
  }

  Widget _buildScholars() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
      children: [
        if (_repo.scholars.isEmpty)
          const EmptyMessage(message: "لسه مفيش مشايخ هنا، قريب إن شاء الله")
        else
          for (final scholar in _repo.scholars)
            ScholarTile(
              scholar: scholar,
              subtitle: [
                if (scholar.title.isNotEmpty) scholar.title,
                "${toArabicDigits(_repo.coursesOf(scholarId: scholar.id).length.toString())} كورس",
              ].join(" · "),
              onTap: () => _open(AppRoutes.scholar, scholar.id),
            ),
      ],
    );
  }
}
