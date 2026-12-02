import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/storage/presentation/cubit/storage_cubit.dart';
import 'package:elbarara/feature/storage/presentation/cubit/storage_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

String formatBytes(int bytes) {
  final mb = bytes / (1024 * 1024);
  final text = mb >= 1
      ? "${mb.toStringAsFixed(1)} ميجا"
      : "${(bytes / 1024).round()} كيلوبايت";
  return toArabicDigits(text);
}

class StorageScreen extends StatelessWidget {
  const StorageScreen({super.key});

  Future<bool> _confirm(BuildContext context, String title, String body) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          title,
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(body, style: TextStyle(fontFamily: AppFonts.cairoFont)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              "إلغاء",
              style: TextStyle(fontFamily: AppFonts.cairoFont),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              "حذف",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
    return result == true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(
              title: "التحميلات والتخزين",
              subtitle: "اللي محفوظ على الموبايل للاستخدام من غير نت",
            ),
            Expanded(
              child: BlocBuilder<StorageCubit, StorageStates>(
                builder: (context, state) {
                  final cubit = StorageCubit.get(context);
                  if (state is StorageLoadingState) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.colors.primary,
                      ),
                    );
                  }
                  return ListView(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                    children: [
                      _SummaryCard(
                        icon: Icons.storage_rounded,
                        title: "بيانات محفوظة",
                        subtitle:
                            "المصحف والأذكار والمواقيت اللي اتفتحت قبل كده · ${formatBytes(cubit.cacheBytes)}",
                        actionLabel: "مسح",
                        onAction: cubit.cacheBytes == 0
                            ? null
                            : () async {
                                if (await _confirm(
                                  context,
                                  "مسح البيانات المحفوظة؟",
                                  "الشاشات هتحتاج نت تاني أول مرة تفتحها",
                                )) {
                                  await cubit.clearCache();
                                }
                              },
                      ),
                      Gap(10.h),
                      _SummaryCard(
                        icon: Icons.headphones_rounded,
                        title: "سور متحمّلة",
                        subtitle:
                            "${toArabicDigits(cubit.downloads.length.toString())} سورة · ${formatBytes(cubit.downloadsBytes)}",
                        actionLabel: "حذف الكل",
                        onAction: cubit.downloads.isEmpty
                            ? null
                            : () async {
                                if (await _confirm(
                                  context,
                                  "حذف كل السور المتحمّلة؟",
                                  "مش هتقدر تسمعها من غير نت لحد ما تحمّلها تاني",
                                )) {
                                  await cubit.deleteAllDownloads();
                                }
                              },
                      ),
                      Gap(16.h),
                      if (cubit.downloads.isEmpty)
                        const EmptyMessage(
                          message: "مفيش سور متحمّلة. دوس على زرار التحميل جنب أي سورة في تاب القرآن",
                        ),
                      for (final item in cubit.downloads)
                        Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          decoration: BoxDecoration(
                            color: context.colors.card,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: context.colors.border),
                          ),
                          child: ListTile(
                            title: Text(
                              "سورة ${item.surahName}",
                              style: TextStyle(
                                fontFamily: AppFonts.cairoFont,
                                fontWeight: FontWeight.w800,
                                color: context.colors.text,
                              ),
                            ),
                            subtitle: Text(
                              [
                                if (item.reciterName.isNotEmpty)
                                  item.reciterName,
                                formatBytes(item.bytes),
                              ].join(" · "),
                              style: TextStyle(
                                fontFamily: AppFonts.cairoFont,
                                fontSize: 11.sp,
                                color: context.colors.muted,
                              ),
                            ),
                            trailing: IconButton(
                              onPressed: () => cubit.deleteDownload(item),
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                color: context.colors.muted,
                              ),
                            ),
                          ),
                        ),
                    ],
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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: context.colors.tint,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: context.colors.primary),
          ),
          Gap(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.text,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 11.sp,
                    color: context.colors.muted,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onAction,
            child: Text(
              actionLabel,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontWeight: FontWeight.bold,
                color: onAction == null ? context.colors.muted : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
