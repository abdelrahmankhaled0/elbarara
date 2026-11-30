import 'package:elbarara/core/utils/arabic_normalizer.dart';
import 'package:elbarara/feature/islamic_names/data/models/islamic_names/response/islamic_names_response/islamic_name.dart';
import 'package:elbarara/feature/islamic_names/data/repo/islamic_names_repo.dart';
import 'package:elbarara/feature/islamic_names/presentation/cubit/islamic_names_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class IslamicNamesCubit extends Cubit<IslamicNamesStates> {
  IslamicNamesCubit({required this.islamicNamesRepo})
    : super(IslamicNamesInitialState());
  static IslamicNamesCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final IslamicNamesRepo islamicNamesRepo;

  List<IslamicName> names = [];
  int currentTab = 0; // 0 = الكل ، 1 = أولاد ، 2 = بنات
  String query = "";

  // الفلترة بتحصل هنا (محليًا) على حسب التاب والبحث
  List<IslamicName> get filteredNames {
    final normalized = normalizeArabic(query).toLowerCase();
    return names.where((name) {
      final genderMatches = switch (currentTab) {
        1 => name.gender == "male",
        2 => name.gender == "female",
        _ => true,
      };
      if (!genderMatches) return false;
      if (normalized.isEmpty) return true;
      return normalizeArabic(name.arabic ?? "").contains(normalized) ||
          (name.name ?? "").toLowerCase().contains(normalized) ||
          (name.meaning ?? "").toLowerCase().contains(normalized);
    }).toList();
  }

  Future<void> getNames() async {
    emit(IslamicNamesGetNamesLoadingState());
    try {
      final response = await islamicNamesRepo.getNames();
      names = response.data?.names ?? [];
      emit(IslamicNamesGetNamesSuccessState());
    } on Exception catch (e) {
      emit(IslamicNamesGetNamesErrorState(error: e.toString()));
    }
  }

  void changeTab(int index) {
    currentTab = index;
    emit(IslamicNamesFilterState());
  }

  void search(String value) {
    query = value;
    emit(IslamicNamesFilterState());
  }
}
