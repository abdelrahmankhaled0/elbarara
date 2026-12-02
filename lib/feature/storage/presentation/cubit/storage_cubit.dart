import 'package:elbarara/core/services/audio_download_service.dart';
import 'package:elbarara/core/services/offline_cache_service.dart';
import 'package:elbarara/feature/quran/data/repo/quran_repo.dart';
import 'package:elbarara/feature/storage/presentation/cubit/storage_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

typedef DownloadedSurah = ({
  int reciter,
  int surah,
  int bytes,
  String surahName,
  String reciterName,
});

// صفحة التخزين: السور المتحمّلة + البيانات المحفوظة للأوفلاين
class StorageCubit extends Cubit<StorageStates> {
  StorageCubit({
    required this.offlineCacheService,
    required this.audioDownloadService,
    required this.quranRepo,
  }) : super(StorageLoadingState());
  static StorageCubit get(BuildContext context) => BlocProvider.of(context);

  final OfflineCacheService offlineCacheService;
  final AudioDownloadService audioDownloadService;
  final QuranRepo quranRepo;

  int cacheBytes = 0;
  List<DownloadedSurah> downloads = [];
  int get downloadsBytes =>
      downloads.fold(0, (total, item) => total + item.bytes);

  Future<void> load() async {
    cacheBytes = await offlineCacheService.sizeInBytes();
    final items = await audioDownloadService.list();
    // الأسماء من المحفوظ (بتشتغل أوفلاين لو الفهرس اتفتح قبل كده)
    final surahs = await _orEmpty(quranRepo.getCachedSurahs);
    final reciters = await _orEmpty(quranRepo.getCachedReciters);
    downloads = [
      for (final item in items)
        (
          reciter: item.reciter,
          surah: item.surah,
          bytes: item.bytes,
          surahName:
              surahs
                  .where((surah) => surah.number == item.surah)
                  .firstOrNull
                  ?.nameArabic ??
              "${item.surah}",
          reciterName:
              reciters
                  .where((reciter) => reciter.id == item.reciter)
                  .firstOrNull
                  ?.nameArabic ??
              "",
        ),
    ];
    emit(StorageLoadedState());
  }

  Future<List<T>> _orEmpty<T>(Future<List<T>> Function() load) async {
    try {
      return await load();
    } on Exception catch (_) {
      return [];
    }
  }

  Future<void> clearCache() async {
    await offlineCacheService.clear();
    await load();
  }

  Future<void> deleteDownload(DownloadedSurah item) async {
    await audioDownloadService.delete(item.reciter, item.surah);
    await load();
  }

  Future<void> deleteAllDownloads() async {
    await audioDownloadService.deleteAll();
    await load();
  }
}
