import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/theme/theme_states.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// الـ ViewModel بتاع الوضع الفاتح/الداكن، متوفر في الأبلكيشن كله (معمول في main.dart)
class ThemeCubit extends Cubit<ThemeStates> {
  ThemeCubit({required this.localStorageService})
    : themeMode = _read(localStorageService),
      super(ThemeInitialState());
  static ThemeCubit get(BuildContext context) => BlocProvider.of(context);

  final LocalStorageService localStorageService;

  // افتراضيًا بيمشي على وضع الموبايل (system) لحد ما المستخدم يختار
  ThemeMode themeMode;

  static ThemeMode _read(LocalStorageService storage) {
    return switch (storage.getString(AppConstants.themeModeKey)) {
      "light" => ThemeMode.light,
      "dark" => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  // هل الأبلكيشن ظاهر داكن دلوقتي؟ (لو system بنسأل الموبايل)
  bool isDark(BuildContext context) => switch (themeMode) {
    ThemeMode.dark => true,
    ThemeMode.light => false,
    ThemeMode.system =>
      MediaQuery.platformBrightnessOf(context) == Brightness.dark,
  };

  Future<void> setDark(bool dark) async {
    themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    await localStorageService.setString(
      AppConstants.themeModeKey,
      dark ? "dark" : "light",
    );
    emit(ThemeChangedState());
  }
}
