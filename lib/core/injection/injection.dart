import 'package:dio/dio.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:elbarara/feature/mutashabihat/data/repo/mutashabihat_repo.dart';
import 'package:elbarara/feature/qibla/data/repo/qibla_repo.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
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
    getIt.registerLazySingleton<Dio>(() => Dio());
    getIt.registerLazySingleton<WebService>(() => WebService(getIt<Dio>()));
    getIt.registerLazySingleton<HomeRepo>(
      () => HomeRepo(
        webService: getIt<WebService>(),
        localStorageService: getIt<LocalStorageService>(),
      ),
    );
    getIt.registerLazySingleton<HomeCubit>(
      () => HomeCubit(homeRepo: getIt<HomeRepo>()),
    );
    getIt.registerLazySingleton<QuranRepo>(
      () => QuranRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<MutashabihatRepo>(
      () => MutashabihatRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<QiblaRepo>(
      () => QiblaRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<ZakatRepo>(
      () => ZakatRepo(webService: getIt<WebService>()),
    );
  }
}
