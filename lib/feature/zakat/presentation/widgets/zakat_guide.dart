import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ZakatGuide extends StatelessWidget {
  const ZakatGuide({super.key});

  static const List<String> points = [
    "الزكاة ٢٫٥٪ من المال اللي بلغ النصاب ومرّ عليه عام هجري كامل (الحول).",
    "النصاب قيمة ٨٥ جرام ذهب عيار ٢٤ (أو ٥٩٥ جرام فضة عند بعض العلماء).",
    "بتجمع النقد والذهب والفضة وعروض التجارة، وتطرح الديون المستحقة عليك.",
    "زكاة الزروع ١٠٪ لو بتُسقى بالمطر و٥٪ لو بتُسقى بالري، وبتطلع وقت الحصاد من غير حول.",
    "الأسعار تقريبية من السوق العالمي، ويُستحسن الرجوع لأهل العلم في الحالات الخاصة.",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Theme(
        // بنشيل الخطوط اللي ExpansionTile بيحطها فوق وتحت
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Icon(Icons.menu_book_outlined, color: context.colors.gold),
          iconColor: context.colors.muted,
          collapsedIconColor: context.colors.muted,
          title: Text(
            "دليل الزكاة",
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              color: context.colors.text,
            ),
          ),
          childrenPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          children: [
            for (final point in points)
              Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("•  ", style: TextStyle(color: context.colors.gold)),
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
      ),
    );
  }
}
