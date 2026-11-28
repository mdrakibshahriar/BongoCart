import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/product/data/datasource/product_remote_datasource.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'getAllProduct sends pagination and sorting without authorization',
    () async {
      SharedPreferences.setMockInitialValues({
        'CACHED_JWT_TOKEN': 'saved-token',
      });
      final preferences = await SharedPreferences.getInstance();
      final dio = Dio();
      final apiClient = ApiClient(dio: dio, preference: preferences);
      RequestOptions? request;

      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            request = options;
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'success': true,
                  'data': {
                    'products': <dynamic>[],
                    'meta': {'total': 0},
                  },
                },
              ),
            );
          },
        ),
      );

      final result = await ProductRemoteDatasourceImpl(
        apiClient: apiClient,
      ).getAllProduct();

      expect(result.products, isEmpty);
      expect(request?.path, ApiEndpoints.products);
      expect(request?.queryParameters, {
        'page': 1,
        'limit': 10,
        'sortBy': 'createdAt',
        'sortOrder': 'desc',
      });
      expect(request?.headers.containsKey('Authorization'), isFalse);
    },
  );

  test('getAllProduct accepts pagination and sorting overrides', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final dio = Dio();
    final apiClient = ApiClient(dio: dio, preference: preferences);
    RequestOptions? request;

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          request = options;
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: {
                'success': true,
                'data': {
                  'products': <dynamic>[],
                  'meta': {'total': 0},
                },
              },
            ),
          );
        },
      ),
    );

    await ProductRemoteDatasourceImpl(
      apiClient: apiClient,
    ).getAllProduct(page: 3, limit: 25, sortBy: 'price', sortOrder: 'asc');

    expect(request?.queryParameters, {
      'page': 3,
      'limit': 25,
      'sortBy': 'price',
      'sortOrder': 'asc',
    });
  });

  test('searchProduct sends the keyword to the search endpoint', () async {
    SharedPreferences.setMockInitialValues({'CACHED_JWT_TOKEN': 'saved-token'});
    final preferences = await SharedPreferences.getInstance();
    final dio = Dio();
    final apiClient = ApiClient(dio: dio, preference: preferences);
    RequestOptions? request;

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          request = options;
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: {'success': true, 'data': <dynamic>[]},
            ),
          );
        },
      ),
    );

    final result = await ProductRemoteDatasourceImpl(
      apiClient: apiClient,
    ).searchProduct(searchKeyword: '  headphones  ');

    expect(result.products, isEmpty);
    expect(request?.path, ApiEndpoints.searchProducts);
    expect(request?.queryParameters, {'searchKeyword': 'headphones'});
    expect(request?.headers.containsKey('Authorization'), isFalse);
  });
}
