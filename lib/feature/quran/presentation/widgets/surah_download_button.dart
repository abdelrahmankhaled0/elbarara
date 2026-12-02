import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// زرار تحميل السورة جنب زرار التشغيل:
// - مش متحمّلة: أيقونة تحميل
// - بتتحمّل: دايرة تقدّم، والضغط بيلغي
// - متحمّلة: علامة صح، والضغط بيسأل عن الحذف
class SurahDownloadButton extends StatelessWidget {
  const SurahDownloadButton({
    super.key,
    required this.isDownloaded,
    required this.progress,
    required this.onDownload,
    required this.onCancel,
    required this.onDelete,
  });
  final bool isDownloaded;
  // null = مش بيتحمّل
  final double? progress;
  final VoidCallback onDownload;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isDownloading = progress != null;
    final size = 36.r;
    return Tooltip(
      message: isDownloading
          ? "إلغاء التحميل"
          : isDownloaded
          ? "متحمّلة (اضغط للحذف)"
          : "تحميل للاستماع من غير نت",
      child: InkResponse(
        onTap: isDownloading
            ? onCancel
            : isDownloaded
            ? onDelete
            : onDownload,
        radius: size * 0.7,
        child: SizedBox(
          width: size,
          height: size,
          child: isDownloading
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: size * 0.75,
                      height: size * 0.75,
                      child: CircularProgressIndicator(
                        // قبل ما نعرف الحجم بتلف من غير نسبة
                        value: progress! > 0 ? progress : null,
                        strokeWidth: 2.5,
                        color: context.colors.primary,
                        backgroundColor: context.colors.tint,
                      ),
                    ),
                    Icon(
                      Icons.close_rounded,
                      size: 14.sp,
                      color: context.colors.primary,
                    ),
                  ],
                )
              : Icon(
                  isDownloaded
                      ? Icons.download_done_rounded
                      : Icons.download_rounded,
                  size: 22.sp,
                  color: isDownloaded
                      ? context.colors.primary
                      : context.colors.muted,
                ),
        ),
      ),
    );
  }
}
