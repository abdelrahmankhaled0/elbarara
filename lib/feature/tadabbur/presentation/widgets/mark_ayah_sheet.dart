import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/tadabbur/presentation/widgets/tag_name_dialog.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// شيت تعليم الآية للتدبر: اختيار التاجز + ملاحظة
// بترجع true لو حاجة اتغيرت (اتحفظت أو اتمسحت)
Future<bool> showMarkAyahSheet(
  BuildContext context, {
  required int surah,
  required int ayah,
  required String surahName,
  required String ayahText,
  // تاج بنختاره تلقائي لو الآية لسه مش متعلّمة (زي اسم الموضوع)
  String? suggestedTag,
  // ملاحظة مبدئية (زي سؤال التدبر اللي المستخدم بيجاوبه)
  String? initialNote,
}) async {
  final changed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.bg,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (context) => MarkAyahSheet(
      surah: surah,
      ayah: ayah,
      surahName: surahName,
      ayahText: ayahText,
      suggestedTag: suggestedTag,
      initialNote: initialNote,
    ),
  );
  return changed ?? false;
}

class MarkAyahSheet extends StatefulWidget {
  const MarkAyahSheet({
    super.key,
    required this.surah,
    required this.ayah,
    required this.surahName,
    required this.ayahText,
    this.suggestedTag,
    this.initialNote,
  });
  final String? suggestedTag;
  final String? initialNote;
  final int surah;
  final int ayah;
  final String surahName;
  final String ayahText;

  @override
  State<MarkAyahSheet> createState() => _MarkAyahSheetState();
}

class _MarkAyahSheetState extends State<MarkAyahSheet> {
  final TadabburRepo _repo = Injection.getIt<TadabburRepo>();
  // الـ controller جوّه الـ State عشان يتقفل مع الشيت نفسه
  late final TextEditingController _noteController;
  late final AyahMark? _existing;
  late List<String> _tags;
  late Set<String> _selected;

  @override
  void initState() {
    super.initState();
    _existing = _repo.markOf(widget.surah, widget.ayah);
    _tags = _repo.getTags();
    _selected = {...?_existing?.tags};
    final suggested = widget.suggestedTag;
    if (_existing == null && suggested != null && suggested.isNotEmpty) {
      _selected.add(suggested);
    }
    // تاجز على الآية اتمسحت من القايمة؟ نظهرها برضه
    for (final tag in _selected) {
      if (!_tags.contains(tag)) _tags.add(tag);
    }
    // لو فيه ملاحظة قديمة والمستخدم بيجاوب سؤال جديد، بنضيف السؤال تحتها
    final note = _existing?.note ?? "";
    final extra = widget.initialNote ?? "";
    _noteController = TextEditingController(
      text: [note, extra].where((part) => part.isNotEmpty).join("\n\n"),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _addTag() async {
    final name = await showTagNameDialog(context, title: "تاج جديد");
    if (name == null || name.isEmpty) return;
    await _repo.addTag(name);
    setState(() {
      if (!_tags.contains(name)) _tags.add(name);
      _selected.add(name);
    });
  }

  Future<void> _save() async {
    final navigator = Navigator.of(context);
    await _repo.saveMark(
      AyahMark(
        surah: widget.surah,
        ayah: widget.ayah,
        surahName: widget.surahName.isNotEmpty
            ? widget.surahName
            : _existing?.surahName ?? "",
        text: widget.ayahText.isNotEmpty
            ? widget.ayahText
            : _existing?.text ?? "",
        tags: _tags.where(_selected.contains).toList(),
        note: _noteController.text.trim(),
        createdAt: _existing?.createdAt ?? DateTime.now(),
      ),
    );
    navigator.pop(true);
  }

  Future<void> _remove() async {
    final navigator = Navigator.of(context);
    await _repo.removeMark(widget.surah, widget.ayah);
    navigator.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontFamily: AppFonts.cairoFont,
      color: context.colors.text,
    );
    return Padding(
      // عشان الكيبورد ميغطيش خانة الملاحظة
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.colors.border,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              Gap(12.h),
              Text(
                _existing == null ? "علّم الآية للتدبر" : "تعديل علامة التدبر",
                style: textStyle.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                "سورة ${widget.surahName} · الآية ${toArabicDigits(widget.ayah.toString())}",
                style: textStyle.copyWith(
                  fontSize: 12.sp,
                  color: context.colors.muted,
                ),
              ),
              if (widget.ayahText.isNotEmpty) ...[
                Gap(10.h),
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: context.colors.tint,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Text(
                    widget.ayahText,
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontSize: 18.sp,
                      height: 1.9,
                      color: context.colors.text,
                    ),
                  ),
                ),
              ],
              Gap(14.h),
              Text(
                "التاجز",
                style: textStyle.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(6.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  for (final tag in _tags)
                    FilterChip(
                      label: Text(
                        tag,
                        style: textStyle.copyWith(fontSize: 12.sp),
                      ),
                      selected: _selected.contains(tag),
                      selectedColor: context.colors.gold.withValues(alpha: 0.3),
                      checkmarkColor: context.colors.primary,
                      backgroundColor: context.colors.card,
                      side: BorderSide(color: context.colors.border),
                      onSelected: (value) => setState(
                        () =>
                            value ? _selected.add(tag) : _selected.remove(tag),
                      ),
                    ),
                  ActionChip(
                    avatar: Icon(
                      Icons.add_rounded,
                      size: 16.sp,
                      color: context.colors.primary,
                    ),
                    label: Text(
                      "تاج جديد",
                      style: textStyle.copyWith(
                        fontSize: 12.sp,
                        color: context.colors.primary,
                      ),
                    ),
                    backgroundColor: context.colors.card,
                    side: BorderSide(color: context.colors.primary),
                    onPressed: _addTag,
                  ),
                ],
              ),
              Gap(14.h),
              TextField(
                controller: _noteController,
                minLines: 2,
                maxLines: 6,
                style: textStyle.copyWith(fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: "اكتب تدبرك أو اللي لمسك في الآية (اختياري)",
                  hintStyle: textStyle.copyWith(
                    fontSize: 13.sp,
                    color: context.colors.muted,
                  ),
                  filled: true,
                  fillColor: context.colors.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(color: context.colors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(color: context.colors.border),
                  ),
                ),
              ),
              Gap(16.h),
              Row(
                children: [
                  if (_existing != null) ...[
                    TextButton.icon(
                      onPressed: _remove,
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: Colors.red,
                      ),
                      label: Text(
                        "إزالة العلامة",
                        style: textStyle.copyWith(color: Colors.red),
                      ),
                    ),
                    Gap(8.w),
                  ],
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: context.colors.primary,
                        foregroundColor: context.colors.onCard,
                        minimumSize: Size.fromHeight(48.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      onPressed: _save,
                      child: Text(
                        "حفظ",
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
