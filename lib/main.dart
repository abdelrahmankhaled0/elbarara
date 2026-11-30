import 'package:easy_localization/easy_localization.dart';
import 'package:elbarara/core/injection/injection.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/core/services/audio_player_service.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/theme/theme_cubit.dart';
import 'package:elbarara/core/theme/theme_states.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_audio_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  // لازم قبل ما الـ AudioPlayer يتعمل: بيخلي التلاوة تكمّل في الخلفية
  // ويظهر إشعار فيه أزرار التحكم (زي سبوتيفاي)
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.elbarara.app.channel.audio',
    androidNotificationChannelName: 'تلاوة القرآن',
    androidNotificationIcon: 'drawable/ic_notification',
    androidNotificationOngoing: true,
  );
  await Injection.configureDependencies();
  // بنجدول إشعارات الأذان للأيام الجاية (من غير ما نأخر فتح الأبلكيشن)
  Injection.getIt<AdhanSchedulerService>().start();

  runApp(
    EasyLocalization(
      path: "assets/translations",
      supportedLocales: [Locale("en"), Locale("ar")],
      startLocale: Locale("ar"),
      fallbackLocale: Locale("en"),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        // مشغّل التلاوة والوضع (فاتح/داكن) متاحين لكل الشاشات
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => QuranAudioCubit(
                quranRepo: Injection.getIt<QuranRepo>(),
                audioPlayerService: Injection.getIt<AudioPlayerService>(),
              ),
            ),
            BlocProvider(
              create: (context) => ThemeCubit(
                localStorageService: Injection.getIt<LocalStorageService>(),
              ),
            ),
          ],
          child: BlocBuilder<ThemeCubit, ThemeStates>(
            builder: (context, themeState) => MaterialApp.router(
              routerConfig: AppRoutes.router,
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: [
                ...context.localizationDelegates,
                ...GlobalMaterialLocalizations.delegates,
              ],
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightMode,
              darkTheme: AppTheme.darkMode,
              themeMode: ThemeCubit.get(context).themeMode,
            ),
          ),
        );
      },
    );
  }
}
