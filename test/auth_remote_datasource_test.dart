import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('getUser sends email in the path and cached JWT as bearer', () async {
    SharedPreferences.setMockInitialValues({
      'CACHED_JWT_TOKEN': 'test-jwt-token',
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
                  'user': {
                    '_id': 'user-id',
                    'firstName': 'Test',
                    'lastName': 'User',
                    'email': 'test@example.com',
                    'role': 'User',
                    'phone': 0,
                    'address': '',
                    'city': '',
                    'postalCode': '',
                    'avatarUrl': '',
                  },
                },
              },
            ),
          );
        },
      ),
    );

    final user = await AuthRemoteDatasourceImpl(
      apiClient: apiClient,
    ).getUser('test@example.com');

    expect(user.email, 'test@example.com');
    expect(user.id, 'user-id');
    expect(
      request?.uri.path.endsWith(
        '${ApiEndpoints.userGet.substring(ApiEndpoints.baseUrl.length)}/test%40example.com',
      ),
      isTrue,
    );
    expect(request?.queryParameters.containsKey('email'), isFalse);
    expect(request?.headers['Authorization'], 'Bearer test-jwt-token');
  });
}
