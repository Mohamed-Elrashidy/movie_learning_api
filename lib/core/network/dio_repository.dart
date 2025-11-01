/// ****************** FILE INFO ******************
/// File Name: dio_repository.dart
/// Purpose: HTTP client wrapper with caching using Dio
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:path_provider/path_provider.dart';

/// Function Name: DioRepository
///
/// Purpose: Provides HTTP client with caching capabilities
///
/// Parameters:
/// - None
///
/// Returns: DioRepository instance
class DioRepository {
  late final Dio _dio;
  late final DioCacheInterceptor _cacheInterceptor;
  late final CacheStore _cacheStore;

  DioRepository._(this._dio, this._cacheInterceptor, this._cacheStore);

  /// Factory constructor to create DioRepository asynchronously
  static Future<DioRepository> create() async {
    final dir = await getTemporaryDirectory();

    // Create a persistent cache store using Hive
    final cacheStore = HiveCacheStore(dir.path);

    final cacheOptions = CacheOptions(
      store: cacheStore,
      policy: CachePolicy.request, // Use cache policy from request
      hitCacheOnErrorExcept: [401, 403],
      maxStale: const Duration(
        seconds: 3000,
      ), // Use stale cache for up to 7 days
      priority: CachePriority.high,
      keyBuilder: (request) => request.uri.toString(),
    );

    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        responseType: ResponseType.json,
      ),
    );

    final cacheInterceptor = DioCacheInterceptor(options: cacheOptions);
    dio.interceptors.add(cacheInterceptor);

    return DioRepository._(dio, cacheInterceptor, cacheStore);
  }

  /// Generic GET request with caching
  Future<Response> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw Exception('GET request failed: ${e.message}');
    }
  }

  /// Clear all cached responses
  Future<void> clearCache() async {
    await _cacheStore.clean();
  }
}
