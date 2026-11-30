import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/feature/azkar/presentation/screens/azkar_screen.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/screens/home_screen.dart';
import 'package:elbarara/feature/layout/layout_screen.dart';
import 'package:elbarara/feature/more/presentation/screens/more_screen.dart';
import 'package:elbarara/feature/mutashabihat/data/repo/mutashabihat_repo.dart';
import 'package:elbarara/feature/mutashabihat/presentation/cubit/mutashabihat_cubit.dart';
import 'package:elbarara/feature/mutashabihat/presentation/screens/mutashabihat_screen.dart';
import 'package:elbarara/feature/onboarding/screens/onboarding_screen.dart';
import 'package:elbarara/feature/prayer_times/data/repo/prayer_times_repo.dart';
import 'package:elbarara/feature/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:elbarara/feature/prayer_times/presentation/screens/prayer_time_screen.dart';
import 'package:elbarara/feature/qibla/data/repo/qibla_repo.dart';
import 'package:elbarara/feature/qibla/presentation/cubit/qibla_cubit.dart';
import 'package:elbarara/feature/qibla/presentation/screens/qibla_screen.dart';
import 'package:elbarara/feature/quran/data/quran_reader_args.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_index_cubit.dart';
import 'package:elbarara/feature/quran/presentation/cubit/quran_reader_cubit.dart';
import 'package:elbarara/feature/quran/presentation/screens/quran_reader_screen.dart';
import 'package:elbarara/feature/quran/presentation/screens/quran_screen.dart';
import 'package:elbarara/feature/splash/splash_screen.dart';
import 'package:elbarara/feature/zakat/data/repo/zakat_repo.dart';
import 'package:elbarara/feature/zakat/presentation/cubit/zakat_cubit.dart';
import 'package:elbarara/feature/zakat/presentation/screens/zakat_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const String splash = "/";
  static const String onboarding = "/onboarding";
  static const String layout = "/home";
  static const String home = "/home";
  static const String quran = "/quran";
  static const String azkar = "/azkar";
  static const String prayerTimes = "/prayer-times";
  static const String more = "/more";
  static const String qibla = "/qibla";
  static const String zakat = "/zakat";
  static const String mutashabihat = "/mutashabihat";
  static const String quranReader = "/quran-reader";
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(
        path: onboarding,
        builder: (context, state) => OnboardingScreen(),
      ),
      // الشاشات دي برّه الـ shell عشان تفتح full screen من غير الـ bottom navigation
      GoRoute(
        path: qibla,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              QiblaCubit(qiblaRepo: Injection.getIt<QiblaRepo>())..getQibla(),
          child: QiblaScreen(),
        ),
      ),
      GoRoute(
        path: zakat,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              ZakatCubit(zakatRepo: Injection.getIt<ZakatRepo>())..getPrices(),
          child: ZakatScreen(),
        ),
      ),
      // المصحف: الـ extra لازم يبقى QuranReaderArgs (سورة أو جزء)
      GoRoute(
        path: quranReader,
        builder: (context, state) => BlocProvider(
          create: (context) => QuranReaderCubit(
            quranRepo: Injection.getIt<QuranRepo>(),
            args: state.extra as QuranReaderArgs,
          )..load(),
          child: const QuranReaderScreen(),
        ),
      ),
      GoRoute(
        path: mutashabihat,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              MutashabihatCubit(
                  mutashabihatRepo: Injection.getIt<MutashabihatRepo>(),
                )
                ..getSurahs()
                ..getVerses(),
          child: MutashabihatScreen(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return LayoutScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: home,
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      HomeCubit(homeRepo: Injection.getIt<HomeRepo>())
                        ..getHijriDate()
                        ..getPrayerTimes()
                        ..getDailyTouches()
                        ..detectLocationIfNeeded(),
                  child: HomeScreen(),
                ),
                routes: [],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: quran,
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      QuranIndexCubit(quranRepo: Injection.getIt<QuranRepo>())
                        ..getSurahs()
                        ..getReciters(),
                  child: QuranScreen(),
                ),
                routes: [],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: azkar,
                builder: (context, state) => AzkarScreen(),
                routes: [],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: prayerTimes,
                builder: (context, state) => BlocProvider(
                  create: (context) => PrayerTimesCubit(
                    prayerTimesRepo: Injection.getIt<PrayerTimesRepo>(),
                  )..getToday(),
                  child: PrayerTimeScreen(),
                ),
                routes: [],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: more,
                builder: (context, state) => MoreScreen(),
                routes: [],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
