import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/offline_cache_service.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// لما مفيش نت بيظهر شريط صغير تحت إن البيانات اللي ظاهرة محفوظة من قبل
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: Injection.getIt<OfflineCacheService>().isOffline,
      builder: (context, isOffline, _) {
        if (!isOffline) return child;
        return Column(
          children: [
            Expanded(
              // الشريط واخد المسافة اللي تحت، فالشاشة متحسبهاش تاني
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: true,
                child: child,
              ),
            ),
            Material(
              color: const Color(0XFF3A3A3A),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 6.h,
                    horizontal: 12.w,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_off_rounded,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                      SizedBox(width: 6.w),
                      Flexible(
                        child: Text(
                          "أنت أوفلاين · بنعرض آخر بيانات اتحمّلت",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
