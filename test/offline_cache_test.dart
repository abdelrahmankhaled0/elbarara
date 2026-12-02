import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:elbarara/core/services/offline_cache_service.dart';
import 'package:flutter_test/flutter_test.dart';

// بيرد بـ JSON لحد ما نقفل "النت"
class _FakeAdapter implements HttpClientAdapter {
  bool online = true;
  int calls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls++;
    if (!online) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    return ResponseBody.fromString(
      jsonEncode({'value': calls, 'url': options.uri.toString()}),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late Directory dir;
  late OfflineCacheService cache;
  late _FakeAdapter adapter;
  late Dio dio;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('offline_cache_test');
    cache = OfflineCacheService()..useDirectory(dir);
    adapter = _FakeAdapter();
    dio = Dio(BaseOptions(baseUrl: 'https://example.test/'))
      ..httpClientAdapter = adapter
      ..interceptors.add(cache.interceptor);
  });

  tearDown(() async {
    await dir.delete(recursive: true);
  });

  test('serves the last saved response when offline', () async {
    final online = await dio.get<Map<String, dynamic>>('api/duas');
    expect(online.data!['value'], 1);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    adapter.online = false;
    final offline = await dio.get<Map<String, dynamic>>('api/duas');
    expect(offline.data!['value'], 1);
    expect(cache.isOffline.value, isTrue);
  });

  test('query parameters are part of the cache key', () async {
    await dio.get('api/quran/surah/1');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    adapter.online = false;
    await expectLater(
      dio.get('api/quran/surah/2'),
      throwsA(isA<DioException>()),
    );
  });

  test('clear removes everything', () async {
    await dio.get('api/duas');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(await cache.sizeInBytes(), greaterThan(0));
    await cache.clear();
    expect(await cache.sizeInBytes(), 0);
  });
}
