import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// كارت "دليل الزكاة" بيفتح ويقفل
// معمول بنفسنا بدل ExpansionTile عشان الأخير بيحط لون ضغطة مستطيل بيطلع برّه الحواف المدوّرة
// الحالة (مفتوح/مقفول) شكل بس فمش محتاجة Cubit، فخليناها جوّه الـ widget
class ZakatGuide extends StatefulWidget {
  const ZakatGuide({super.key});

  static const List<String> points = [
    "الزكاة ٢٫٥٪ من المال اللي بلغ النصاب ومرّ عليه عام هجري كامل (الحول).",
    "النصاب قيمة ٨٥ جرام ذهب عيار ٢٤ (أو ٥٩٥ جرام فضة عند بعض العلماء).",
    "بتجمع النقد والذهب والفضة وعروض التجارة، وتطرح الديون المستحقة عليك.",
    "زكاة الزروع ١٠٪ لو بتُسقى بالمطر و٥٪ لو بتُسقى بالري، وبتطلع وقت الحصاد من غير حول.",
    "الأسعار تقريبية من السوق العالمي، ويُستحسن الرجوع لأهل العلم في الحالات الخاصة.",
  ];

  @override
  State<ZakatGuide> createState() => _ZakatGuideState();
}

class _ZakatGuideState extends State<ZakatGuide> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          // الهيدر: الضغطة بتفتح/تقفل من غير أي overlay
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => isExpanded = !isExpanded),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              child: Row(
                children: [
                  Icon(Icons.menu_book_outlined, color: context.colors.gold),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      "دليل الزكاة",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.text,
                      ),
                    ),
                  ),
                  // السهم بيلف نص لفة لما الكارت يفتح
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // المحتوى بيظهر ويختفي بأنيميشن ناعم
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: isExpanded
                ? Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                    child: Column(
                      children: [
                        Divider(color: context.colors.border, height: 1),
                        Gap(12.h),
                        for (final point in ZakatGuide.points)
                          Padding(
                            padding: EdgeInsets.only(bottom: 6.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "•  ",
                                  style: TextStyle(color: context.colors.gold),
                                ),
                                Expanded(
                                  child: Text(
                                    point,
                                    style: TextStyle(
                                      fontFamily: AppFonts.cairoFont,
                                      fontSize: 12.sp,
                                      height: 1.8,
                                      color: context.colors.text,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
