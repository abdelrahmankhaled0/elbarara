import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/feature/azkar/presentation/screens/azkar_screen.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/screens/home_screen.dart';
import 'package:elbarara/feature/layout/layout_screen.dart';
import 'package:elbarara/feature/more/presentation/screens/more_screen.dart';
import 'package:elbarara/feature/onboarding/screens/onboarding_screen.dart';
import 'package:elbarara/feature/prayer_times/presentation/screens/prayer_time_screen.dart';
import 'package:elbarara/feature/quran/presentation/screens/quran_screen.dart';
import 'package:elbarara/feature/splash/splash_screen.dart';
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
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(
        path: onboarding,
        builder: (context, state) => OnboardingScreen(),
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
                        ..getDailyTouches(),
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
                builder: (context, state) => QuranScreen(),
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
                builder: (context, state) => PrayerTimeScreen(),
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
