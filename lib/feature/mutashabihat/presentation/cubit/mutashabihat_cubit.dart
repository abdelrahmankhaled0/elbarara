import 'package:dio/dio.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/mutashabih_verse.dart';
import 'package:elbarara/feature/mutashabihat/data/repo/mutashabihat_repo.dart';
import 'package:elbarara/feature/mutashabihat/presentation/cubit/mutashabihat_states.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MutashabihatCubit extends Cubit<MutashabihatStates> {
  MutashabihatCubit({required this.mutashabihatRepo})
    : super(MutashabihatInitialState());
  static MutashabihatCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final MutashabihatRepo mutashabihatRepo;

  List<SurahInfo> surahs = [];
  int selectedSurah = 2; // بنبدأ بالبقرة لأنها أكتر سورة فيها متشابهات
  List<MutashabihVerse> verses = [];
  int page = 1;
  int totalPages = 1;
  bool get hasMore => page < totalPages;

  Future<void> getSurahs() async {
    try {
      final response = await mutashabihatRepo.getSurahs();
      surahs = response.data?.surahs ?? [];
      emit(MutashabihatGetSurahsSuccessState());
    } on Exception catch (e) {
      emit(MutashabihatGetSurahsErrorState(error: e.toString()));
    }
  }

  Future<void> selectSurah(int surah) async {
    selectedSurah = surah;
    await getVerses();
  }

  // أول صفحة من السورة المختارة
  Future<void> getVerses() async {
    emit(MutashabihatGetVersesLoadingState());
    page = 1;
    verses = [];
    await _fetchPage();
  }

  // الصفحة اللي بعدها (pagination)
  Future<void> loadMore() async {
    if (!hasMore || state is MutashabihatLoadMoreLoadingState) return;
    emit(MutashabihatLoadMoreLoadingState());
    page++;
    await _fetchPage();
  }

  Future<void> _fetchPage() async {
    try {
      final response = await mutashabihatRepo.getSurahMutashabihat(
        surah: selectedSurah,
        page: page,
      );
      verses.addAll(response.data?.verses ?? []);
      totalPages = response.data?.totalPages ?? 1;
      emit(MutashabihatGetVersesSuccessState());
    } on DioException catch (e) {
      // 404 = السورة ملهاش متشابهات
      if (e.response?.statusCode == 404) {
        totalPages = 1;
        emit(MutashabihatGetVersesSuccessState());
      } else {
        emit(MutashabihatGetVersesErrorState(error: e.toString()));
      }
    } on Exception catch (e) {
      emit(MutashabihatGetVersesErrorState(error: e.toString()));
    }
  }
}
