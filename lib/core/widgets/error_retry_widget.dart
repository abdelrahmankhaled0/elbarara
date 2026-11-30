import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ErrorRetryWidget extends StatelessWidget {
  const ErrorRetryWidget({
    super.key,
    required this.onRetry,
    this.message = "حصلت مشكلة في التحميل",
  });
  final VoidCallback onRetry;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 13.sp,
              color: AppColors.lightColorLight,
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(
              "إعادة المحاولة",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColorLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
