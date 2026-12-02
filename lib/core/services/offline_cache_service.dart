import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

// بيحفظ آخر رد ناجح لكل طلب GET على الموبايل، ولو مفيش نت بيرجّعه بدل الخطأ
// كده أي شاشة اتفتحت قبل كده هتشتغل أوفلاين من غير ما نعدّل فيها
class OfflineCacheService {
  // حد أقصى للمساحة؛ لما نعدّيه بنمسح الأقدم
  static const int maxBytes = 60 * 1024 * 1024;

  // true = آخر طلب فشل بسبب النت (بيظهر شريط "أنت أوفلاين")
  final ValueNotifier<bool> isOffline = ValueNotifier(false);

  Directory? _dir;
  int _writesSincePrune = 0;
  Timer? _recheckTimer;

  OfflineCacheService() {
    isOffline.addListener(_onOfflineChanged);
  }

  // وإحنا أوفلاين بنجرّب كل شوية لو النت رجع، عشان الشريط يختفي لوحده
  void _onOfflineChanged() {
    _recheckTimer?.cancel();
    if (!isOffline.value) return;
    _recheckTimer = Timer.periodic(const Duration(seconds: 20), (_) async {
      try {
        final response = await Dio(
          BaseOptions(connectTimeout: const Duration(seconds: 5)),
        ).head<void>("https://ummahapi.com/");
        if ((response.statusCode ?? 0) < 500) isOffline.value = false;
      } on DioException catch (e) {
        // أي رد من السيرفر (حتى لو خطأ) معناه إن النت رجع
        if (e.response != null) isOffline.value = false;
      }
    });
  }

  Future<void> init() async {
    if (kIsWeb) return;
    try {
      final base = await getApplicationSupportDirectory();
      _dir = Directory("${base.path}/http_cache");
      await _dir!.create(recursive: true);
      _prune().ignore();
    } on Exception catch (_) {
      _dir = null;
    }
  }

  @visibleForTesting
  void useDirectory(Directory directory) => _dir = directory;

  Interceptor get interceptor => _OfflineCacheInterceptor(this);

  // اسم الملف = hash للـ URL (FNV-1a)
  String _fileName(String key) {
    var hash = 0xcbf29ce484222325;
    for (final unit in utf8.encode(key)) {
      hash ^= unit;
      hash = (hash * 0x100000001b3) & 0xFFFFFFFFFFFFFFFF;
    }
    return "${hash.toUnsigned(64).toRadixString(16)}.json";
  }

  File? _file(String key) =>
      _dir == null ? null : File("${_dir!.path}/${_fileName(key)}");

  Future<void> save(String key, Object data) async {
    final file = _file(key);
    if (file == null) return;
    try {
      await file.writeAsString(jsonEncode({"url": key, "data": data}));
      if (++_writesSincePrune >= 25) {
        _writesSincePrune = 0;
        await _prune();
      }
    } on Exception catch (_) {
      // مساحة الموبايل مليانة مثلًا: مش مشكلة، الطلب نفسه نجح
    }
  }

  Future<Object?> read(String key) async {
    final file = _file(key);
    if (file == null || !await file.exists()) return null;
    try {
      final json = jsonDecode(await file.readAsString());
      if (json is! Map || json["url"] != key) return null;
      return json["data"];
    } on Exception catch (_) {
      return null;
    }
  }

  Future<List<File>> _files() async {
    if (_dir == null || !await _dir!.exists()) return [];
    return _dir!.list().where((entity) => entity is File).cast<File>().toList();
  }

  Future<int> sizeInBytes() async {
    var total = 0;
    for (final file in await _files()) {
      total += await file.length();
    }
    return total;
  }

  Future<void> clear() async {
    for (final file in await _files()) {
      await file.delete();
    }
  }

  // بنمسح الأقدم لحد ما نرجع تحت الحد الأقصى
  Future<void> _prune() async {
    try {
      final files = <({File file, int size, DateTime modified})>[];
      var total = 0;
      for (final file in await _files()) {
        final stat = await file.stat();
        files.add((file: file, size: stat.size, modified: stat.modified));
        total += stat.size;
      }
      if (total <= maxBytes) return;
      files.sort((a, b) => a.modified.compareTo(b.modified));
      for (final item in files) {
        if (total <= maxBytes * 0.8) break;
        await item.file.delete();
        total -= item.size;
      }
    } on Exception catch (_) {}
  }
}

class _OfflineCacheInterceptor extends Interceptor {
  _OfflineCacheInterceptor(this.cache);
  final OfflineCacheService cache;

  static const fromCacheKey = "from_offline_cache";

  bool _isGet(RequestOptions options) => options.method.toUpperCase() == "GET";

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final options = response.requestOptions;
    if (_isGet(options) && response.statusCode == 200 && response.data is Map) {
      cache.save(options.uri.toString(), response.data as Object);
      cache.isOffline.value = false;
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isNetworkError = switch (err.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout => true,
      DioExceptionType.unknown => err.error is SocketException,
      _ => false,
    };
    final isServerError = (err.response?.statusCode ?? 0) >= 500;
    if (isNetworkError) cache.isOffline.value = true;
    if (!_isGet(options) || !(isNetworkError || isServerError)) {
      return handler.next(err);
    }
    final data = await cache.read(options.uri.toString());
    if (data == null) return handler.next(err);
    handler.resolve(
      Response(
        requestOptions: options,
        data: data,
        statusCode: 200,
        extra: {fromCacheKey: true},
      ),
    );
  }
}
