import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  final Dio dio;
  final SharedPreferences preference;

  ApiClient({required this.dio, required this.preference}) {
    dio.options = BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = preference.getString('CACHED_JWT_TOKEN');
          final skipAuth = options.extra['skipAuth'] == true;
          if (!skipAuth && token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) {
          return handler.next(error);
        },
      ),
    );
  }
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    bool requiresAuth = true,
  }) => dio.get(
    path,
    queryParameters: queryParameters,
    options: Options(extra: {'skipAuth': !requiresAuth}),
  );
  Future<Response> post(String path, {dynamic data}) =>
      dio.post(path, data: data);
  Future<Response> patch(String path, {dynamic data}) =>
      dio.patch(path, data: data);
  Future<Response> delete(String path) => dio.delete(path);
}
