import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/core/services/audio_download_service.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:elbarara/core/services/offline_cache_service.dart';
import 'package:elbarara/feature/storage/presentation/cubit/storage_cubit.dart';
import 'package:elbarara/feature/storage/presentation/screens/storage_screen.dart';
import 'package:elbarara/feature/azkar/data/repo/azkar_repo.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_cubit.dart';
import 'package:elbarara/feature/azkar/presentation/screens/azkar_screen.dart';
import 'package:elbarara/feature/azkar/presentation/screens/hadith_reader_screen.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/hadith.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/home/presentation/screens/home_screen.dart';
import 'package:elbarara/feature/layout/layout_screen.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_ul_husna_repo.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/cubit/asma_ul_husna_cubit.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/screens/asma_ul_husna_screen.dart';
import 'package:elbarara/feature/hijri_calendar/data/repo/hijri_calendar_repo.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/cubit/hijri_calendar_cubit.dart';
import 'package:elbarara/feature/hijri_calendar/presentation/screens/hijri_calendar_screen.dart';
import 'package:elbarara/feature/islamic_names/data/repo/islamic_names_repo.dart';
import 'package:elbarara/feature/islamic_names/presentation/cubit/islamic_names_cubit.dart';
import 'package:elbarara/feature/islamic_names/presentation/screens/islamic_names_screen.dart';
import 'package:elbarara/feature/more/data/repo/more_repo.dart';
import 'package:elbarara/feature/more/presentation/cubit/more_cubit.dart';
import 'package:elbarara/feature/more/presentation/screens/more_screen.dart';
import 'package:elbarara/feature/prayer_times/presentation/screens/ramadan_screen.dart';
import 'package:elbarara/feature/mutashabihat/data/repo/mutashabihat_repo.dart';
import 'package:elbarara/feature/notification_settings/presentation/cubit/notification_settings_cubit.dart';
import 'package:elbarara/feature/notification_settings/presentation/screens/notification_settings_screen.dart';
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
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/tadabbur/presentation/cubit/tadabbur_cubit.dart';
import 'package:elbarara/feature/tadabbur/presentation/screens/tadabbur_screen.dart';
import 'package:elbarara/feature/courses/presentation/screens/course_details_screen.dart';
import 'package:elbarara/feature/courses/presentation/screens/courses_screen.dart';
import 'package:elbarara/feature/courses/presentation/screens/scholar_screen.dart';
import 'package:elbarara/feature/topics/presentation/screens/topic_details_screen.dart';
import 'package:elbarara/feature/topics/presentation/screens/topics_screen.dart';
import 'package:elbarara/feature/why/presentation/screens/why_article_screen.dart';
import 'package:elbarara/feature/why/presentation/screens/why_list_screen.dart';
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
  static const String asmaUlHusna = "/asma-ul-husna";
  static const String islamicNames = "/islamic-names";
  static const String hijriCalendar = "/hijri-calendar";
  static const String ramadan = "/ramadan";
  static const String hadithReader = "/hadith-reader";
  static const String notificationSettings = "/notification-settings";
  static const String storage = "/storage";
  static const String tadabbur = "/tadabbur";
  static const String why = "/why";
  static const String whyArticle = "/why-article";
  static const String topics = "/topics";
  static const String topicDetails = "/topic-details";
  static const String courses = "/courses";
  static const String courseDetails = "/course-details";
  static const String scholar = "/scholar";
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
            tadabburRepo: Injection.getIt<TadabburRepo>(),
            args: state.extra as QuranReaderArgs,
          )..load(),
          child: const QuranReaderScreen(),
        ),
      ),
      GoRoute(
        path: asmaUlHusna,
        builder: (context, state) => BlocProvider(
          create: (context) => AsmaUlHusnaCubit(
            asmaUlHusnaRepo: Injection.getIt<AsmaUlHusnaRepo>(),
          )..getNames(),
          child: const AsmaUlHusnaScreen(),
        ),
      ),
      GoRoute(
        path: islamicNames,
        builder: (context, state) => BlocProvider(
          create: (context) => IslamicNamesCubit(
            islamicNamesRepo: Injection.getIt<IslamicNamesRepo>(),
          )..getNames(),
          child: const IslamicNamesScreen(),
        ),
      ),
      GoRoute(
        path: hijriCalendar,
        builder: (context, state) => BlocProvider(
          create: (context) => HijriCalendarCubit(
            hijriCalendarRepo: Injection.getIt<HijriCalendarRepo>(),
          )..init(),
          child: const HijriCalendarScreen(),
        ),
      ),
      GoRoute(
        path: ramadan,
        builder: (context, state) => BlocProvider(
          create: (context) => PrayerTimesCubit(
            prayerTimesRepo: Injection.getIt<PrayerTimesRepo>(),
          )..getRamadan(),
          child: const RamadanScreen(),
        ),
      ),
      GoRoute(
        path: notificationSettings,
        builder: (context, state) => BlocProvider(
          create: (context) => NotificationSettingsCubit(
            scheduler: Injection.getIt<AdhanSchedulerService>(),
          )..init(),
          child: const NotificationSettingsScreen(),
        ),
      ),
      GoRoute(
        path: storage,
        builder: (context, state) => BlocProvider(
          create: (context) => StorageCubit(
            offlineCacheService: Injection.getIt<OfflineCacheService>(),
            audioDownloadService: Injection.getIt<AudioDownloadService>(),
            quranRepo: Injection.getIt<QuranRepo>(),
          )..load(),
          child: const StorageScreen(),
        ),
      ),
      GoRoute(
        path: tadabbur,
        builder: (context, state) => BlocProvider(
          create: (context) => TadabburCubit(
            tadabburRepo: Injection.getIt<TadabburRepo>(),
            quranRepo: Injection.getIt<QuranRepo>(),
          )..load(),
          child: const TadabburScreen(),
        ),
      ),
      GoRoute(path: why, builder: (context, state) => const WhyListScreen()),
      GoRoute(path: topics, builder: (context, state) => const TopicsScreen()),
      GoRoute(
        path: courses,
        builder: (context, state) => const CoursesScreen(),
      ),
      // الـ extra لازم يبقى id الكورس/الشيخ (String)
      GoRoute(
        path: courseDetails,
        builder: (context, state) =>
            CourseDetailsScreen(courseId: state.extra as String),
      ),
      GoRoute(
        path: scholar,
        builder: (context, state) =>
            ScholarScreen(scholarId: state.extra as String),
      ),
      // الـ extra لازم يبقى id الموضوع (String)
      GoRoute(
        path: topicDetails,
        builder: (context, state) =>
            TopicDetailsScreen(topicId: state.extra as String),
      ),
      // الـ extra لازم يبقى id المقال (String)
      GoRoute(
        path: whyArticle,
        builder: (context, state) =>
            WhyArticleScreen(articleId: state.extra as String),
      ),
      // الـ extra لازم يبقى Hadith
      GoRoute(
        path: hadithReader,
        builder: (context, state) =>
            HadithReaderScreen(hadith: state.extra as Hadith),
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
                builder: (context, state) => BlocProvider(
                  create: (context) => AzkarCubit(
                    azkarRepo: Injection.getIt<AzkarRepo>(),
                    pendingCategory: Injection.getIt<NotificationService>()
                        .pendingAzkarCategory,
                  )..getDuas(),
                  child: AzkarScreen(),
                ),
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
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      MoreCubit(moreRepo: Injection.getIt<MoreRepo>())
                        ..getPrices(),
                  child: MoreScreen(),
                ),
                routes: [],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
