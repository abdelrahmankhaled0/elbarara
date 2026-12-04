import 'package:dio/dio.dart';
import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/core/services/audio_download_service.dart';
import 'package:elbarara/core/services/audio_player_service.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/location_service.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:elbarara/core/services/offline_cache_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_meanings_repo.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_ul_husna_repo.dart';
import 'package:elbarara/feature/azkar/data/repo/azkar_repo.dart';
import 'package:elbarara/feature/courses/data/repo/courses_repo.dart';
import 'package:elbarara/feature/hijri_calendar/data/repo/hijri_calendar_repo.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/islamic_names/data/repo/islamic_names_repo.dart';
import 'package:elbarara/feature/more/data/repo/more_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/mutashabihat/data/repo/mutashabihat_repo.dart';
import 'package:elbarara/feature/prayer_times/data/repo/prayer_times_repo.dart';
import 'package:elbarara/feature/qibla/data/repo/qibla_repo.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/tadabbur/data/repo/tadabbur_repo.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/feature/zakat/data/repo/zakat_repo.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Injection {
  static final getIt = GetIt.instance;
  // بقت async عشان SharedPreferences لازم تستنى تتفتح قبل ما نستخدمها
  static Future<void> configureDependencies() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<LocalStorageService>(
      () => LocalStorageService(sharedPreferences: sharedPreferences),
    );
    getIt.registerLazySingleton<LocationService>(() => LocationService());
    getIt.registerLazySingleton<AudioPlayerService>(() => AudioPlayerService());
    getIt.registerLazySingleton<UserSettingsService>(
      () => UserSettingsService(
        localStorageService: getIt<LocalStorageService>(),
        locationService: getIt<LocationService>(),
      ),
    );
    // الحفظ للأوفلاين وتحميلات التلاوة محتاجين يقروا الملفات قبل أول طلب
    final offlineCacheService = OfflineCacheService();
    final audioDownloadService = AudioDownloadService();
    // المحتوى الثابت (معاني الأسماء و"ليه؟") ملفات جوّه الأبلكيشن
    final asmaMeaningsRepo = AsmaMeaningsRepo();
    final whyRepo = WhyRepo();
    final topicsRepo = TopicsRepo();
    await Future.wait([
      offlineCacheService.init(),
      audioDownloadService.init(),
      asmaMeaningsRepo.load(),
      whyRepo.load(),
      topicsRepo.load(),
    ]);
    getIt.registerSingleton<AsmaMeaningsRepo>(asmaMeaningsRepo);
    getIt.registerSingleton<WhyRepo>(whyRepo);
    getIt.registerSingleton<TopicsRepo>(topicsRepo);
    // الكورسات: آخر نسخة محفوظة من GitHub أو اللي جوّه الأبلكيشن
    final coursesRepo = CoursesRepo(
      localStorageService: getIt<LocalStorageService>(),
    );
    await coursesRepo.load();
    getIt.registerSingleton<CoursesRepo>(coursesRepo);
    getIt.registerSingleton<OfflineCacheService>(offlineCacheService);
    getIt.registerSingleton<AudioDownloadService>(audioDownloadService);
    getIt.registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          // من غير نت الطلب يفشل بسرعة ونرجع للمحفوظ
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 30),
        ),
      )..interceptors.add(offlineCacheService.interceptor),
    );
    getIt.registerLazySingleton<WebService>(() => WebService(getIt<Dio>()));
    getIt.registerLazySingleton<NotificationService>(
      () => NotificationService(),
    );
    getIt.registerLazySingleton<AdhanSchedulerService>(
      () => AdhanSchedulerService(
        webService: getIt<WebService>(),
        userSettingsService: getIt<UserSettingsService>(),
        notificationService: getIt<NotificationService>(),
        localStorageService: getIt<LocalStorageService>(),
      ),
    );
    getIt.registerLazySingleton<TadabburRepo>(
      () => TadabburRepo(localStorageService: getIt<LocalStorageService>()),
    );
    getIt.registerLazySingleton<HomeRepo>(
      () => HomeRepo(
        webService: getIt<WebService>(),
        localStorageService: getIt<LocalStorageService>(),
        userSettingsService: getIt<UserSettingsService>(),
        adhanSchedulerService: getIt<AdhanSchedulerService>(),
        tadabburRepo: getIt<TadabburRepo>(),
      ),
    );
    getIt.registerLazySingleton<HomeCubit>(
      () => HomeCubit(homeRepo: getIt<HomeRepo>()),
    );
    getIt.registerLazySingleton<QuranRepo>(
      () => QuranRepo(
        webService: getIt<WebService>(),
        userSettingsService: getIt<UserSettingsService>(),
        audioDownloadService: getIt<AudioDownloadService>(),
      ),
    );
    getIt.registerLazySingleton<MutashabihatRepo>(
      () => MutashabihatRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<QiblaRepo>(
      () => QiblaRepo(
        webService: getIt<WebService>(),
        userSettingsService: getIt<UserSettingsService>(),
      ),
    );
    getIt.registerLazySingleton<PrayerTimesRepo>(
      () => PrayerTimesRepo(
        webService: getIt<WebService>(),
        userSettingsService: getIt<UserSettingsService>(),
      ),
    );
    getIt.registerLazySingleton<ZakatRepo>(
      () => ZakatRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<MoreRepo>(
      () => MoreRepo(
        webService: getIt<WebService>(),
        adhanSchedulerService: getIt<AdhanSchedulerService>(),
      ),
    );
    getIt.registerLazySingleton<AsmaUlHusnaRepo>(
      () => AsmaUlHusnaRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<IslamicNamesRepo>(
      () => IslamicNamesRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<HijriCalendarRepo>(
      () => HijriCalendarRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<AzkarRepo>(
      () => AzkarRepo(webService: getIt<WebService>()),
    );
  }
}
