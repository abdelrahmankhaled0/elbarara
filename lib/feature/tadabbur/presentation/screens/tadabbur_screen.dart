import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/quran_reader_args.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';
import 'package:elbarara/feature/tadabbur/presentation/cubit/tadabbur_cubit.dart';
import 'package:elbarara/feature/tadabbur/presentation/cubit/tadabbur_states.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/ayah_mark_card.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/mark_ayah_sheet.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/tag_name_dialog.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/feature/why/presentation/widgets/why_link.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// "تدبراتي": كل الآيات المعلّمة متقسمة بالتاجز
class TadabburScreen extends StatelessWidget {
  const TadabburScreen({super.key});

  Future<void> _openInMushaf(BuildContext context, AyahMark mark) async {
    final cubit = TadabburCubit.get(context);
    await AppNavigation.push(
      context,
      AppRoutes.quranReader,
      extra: QuranReaderArgs.surah(mark.surah, initialAyah: mark.ayah),
    );
    // ممكن يكون عدّل العلامة من جوّه المصحف
    cubit.load();
  }

  Future<void> _edit(BuildContext context, AyahMark mark) async {
    final cubit = TadabburCubit.get(context);
    final changed = await showMarkAyahSheet(
      context,
      surah: mark.surah,
      ayah: mark.ayah,
      surahName: mark.surahName,
      ayahText: mark.text,
    );
    if (changed) cubit.load();
  }

  Future<void> _tagOptions(BuildContext context, String tag) async {
    final cubit = TadabburCubit.get(context);
    final style = TextStyle(fontFamily: AppFonts.cairoFont);
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: context.colors.bg,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                tag,
                style: style.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text("تعديل اسم التاج", style: style),
              onTap: () => Navigator.pop(sheetContext, "rename"),
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline_rounded,
                color: Colors.red,
              ),
              title: Text(
                "مسح التاج (الآيات مش هتتمسح)",
                style: style.copyWith(color: Colors.red),
              ),
              onTap: () => Navigator.pop(sheetContext, "delete"),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    if (action == "rename") {
      final name = await showTagNameDialog(
        context,
        title: "تعديل اسم التاج",
        initialValue: tag,
      );
      if (name != null && name.isNotEmpty) await cubit.renameTag(tag, name);
    } else if (action == "delete") {
      await cubit.deleteTag(tag);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = TadabburCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TadabburCubit, TadabburStates>(
          builder: (context, state) {
            final marks = cubit.marks;
            return Column(
              children: [
                AppHeader(
                  title: "تدبراتي",
                  subtitle:
                      "${toArabicDigits(cubit.totalCount.toString())} آية معلّمة",
                  trailing: IconButton(
                    tooltip: "ليه أتدبر القرآن؟",
                    onPressed: () => AppNavigation.push(
                      context,
                      AppRoutes.whyArticle,
                      extra: WhyRepo.tadabburId,
                    ),
                    icon: Icon(
                      Icons.help_outline_rounded,
                      color: context.colors.primary,
                    ),
                  ),
                ),
                SizedBox(
                  height: 44.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    children: [
                      _TagChip(
                        label: "الكل",
                        count: cubit.totalCount,
                        selected: cubit.selectedTag == null,
                        onTap: () => cubit.selectTag(null),
                      ),
                      for (final tag in cubit.tags)
                        _TagChip(
                          label: tag,
                          count: cubit.countOf(tag),
                          selected: cubit.selectedTag == tag,
                          onTap: () => cubit.selectTag(tag),
                          onLongPress: () => _tagOptions(context, tag),
                        ),
                    ],
                  ),
                ),
                Gap(8.h),
                Expanded(
                  child: marks.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            EmptyMessage(
                              message: cubit.totalCount == 0
                                  ? "لسه مفيش آيات معلّمة\nافتح أي آية في المصحف ودوس \"علّم للتدبر\""
                                  : "مفيش آيات على التاج ده",
                            ),
                            if (cubit.totalCount == 0)
                              const WhyLink(
                                label: "ليه أتدبر القرآن؟",
                                articleId: WhyRepo.tadabburId,
                              ),
                          ],
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                          itemCount: marks.length,
                          separatorBuilder: (_, _) => Gap(10.h),
                          itemBuilder: (context, index) => AyahMarkCard(
                            mark: marks[index],
                            onTap: () => _openInMushaf(context, marks[index]),
                            onEdit: () => _edit(context, marks[index]),
                            onTagTap: cubit.selectTag,
                          ),
                        ),
                ),
                if (cubit.tags.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Text(
                      "اضغط مطوّلًا على أي تاج لتعديله أو مسحه",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 10.sp,
                        color: context.colors.muted,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.onLongPress,
  });
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 8.w),
      child: GestureDetector(
        onLongPress: onLongPress,
        child: ChoiceChip(
          label: Text(
            "$label (${toArabicDigits(count.toString())})",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: selected ? context.colors.onCard : context.colors.text,
            ),
          ),
          selected: selected,
          showCheckmark: false,
          selectedColor: context.colors.primary,
          backgroundColor: context.colors.card,
          side: BorderSide(
            color: selected ? context.colors.primary : context.colors.border,
          ),
          onSelected: (_) => onTap(),
        ),
      ),
    );
  }
}
