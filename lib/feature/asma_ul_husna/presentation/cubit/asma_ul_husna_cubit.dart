import 'package:elbarara/core/utils/arabic_normalizer.dart';
import 'package:elbarara/feature/asma_ul_husna/data/repo/asma_ul_husna_repo.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/cubit/asma_ul_husna_states.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AsmaUlHusnaCubit extends Cubit<AsmaUlHusnaStates> {
  AsmaUlHusnaCubit({required this.asmaUlHusnaRepo})
    : super(AsmaUlHusnaInitialState());
  static AsmaUlHusnaCubit get(BuildContext context) => BlocProvider.of(context);

  final AsmaUlHusnaRepo asmaUlHusnaRepo;

  List<AllahName> names = [];
  List<AllahName> filteredNames = [];

  Future<void> getNames() async {
    emit(AsmaUlHusnaGetNamesLoadingState());
    try {
      final response = await asmaUlHusnaRepo.getNames();
      names = response.data?.names ?? [];
      filteredNames = names;
      emit(AsmaUlHusnaGetNamesSuccessState());
    } on Exception catch (e) {
      emit(AsmaUlHusnaGetNamesErrorState(error: e.toString()));
    }
  }

  // البحث بالاسم العربي (من غير تشكيل) أو المعنى الإنجليزي أو الرقم
  void search(String query) {
    final normalized = normalizeArabic(query).toLowerCase();
    filteredNames = normalized.isEmpty
        ? names
        : names.where((name) {
            return normalizeArabic(name.arabic ?? "").contains(normalized) ||
                (name.english ?? "").toLowerCase().contains(normalized) ||
                (name.transliteration ?? "").toLowerCase().contains(
                  normalized,
                ) ||
                name.number.toString() == normalized;
          }).toList();
    emit(AsmaUlHusnaSearchState());
  }
}
