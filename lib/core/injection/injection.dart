import 'package:dio/dio.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/feature/home/data/repo/home_repo.dart';
import 'package:elbarara/feature/home/presentation/cubit/home_cubit.dart';
import 'package:get_it/get_it.dart';

class Injection {
  static final getIt = GetIt.instance;
  static void configureDependencies() {
    getIt.registerLazySingleton<Dio>(() => Dio());
    getIt.registerLazySingleton<WebService>(() => WebService(getIt<Dio>()));
    getIt.registerLazySingleton<HomeRepo>(
      () => HomeRepo(webService: getIt<WebService>()),
    );
    getIt.registerLazySingleton<HomeCubit>(
      () => HomeCubit(homeRepo: getIt<HomeRepo>()),
    );
  }
}
