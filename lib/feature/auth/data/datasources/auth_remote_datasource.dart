import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/auth/data/models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<({UserModel user, String token})> login({
    required String email,
    required String password,
  });
  Future<({UserModel user, String token})> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
  Future<UserModel> getUser(String email);
  Future<UserModel> updateAddress({
    required String address,
    required String city,
    required String postalCode,
  });
  Future<UserModel> updateProfile({
    required String phone,
    required String gender,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final ApiClient apiClient;
  AuthRemoteDatasourceImpl({required this.apiClient});

  @override
  Future<({UserModel user, String token})> login({
    required String email,
    required String password,
  }) async {
    final response = await apiClient.post(
      ApiEndpoints.userLogin,
      data: {'email': email, 'password': password},
    );

    //print(ApiEndpoints.userLogin);
    //print(response.data);
    if (response.statusCode == 200 && response.data['success'] == true) {
      final userData = response.data['data'];
      final user = UserModel.fromJson(userData['user']);
      final token = userData['accessToken'] as String;
      //print(token);
      return (user: user, token: token);
    } else {
      throw Exception(response.data['message'] ?? 'Login failed');
    }
  }

  @override
  Future<UserModel> getUser(String email) async {
    final response = await apiClient.get(
      '${ApiEndpoints.userGet}/${Uri.encodeComponent(email)}',
    );
    if (response.statusCode == 200 && response.data['success'] == true) {
      return UserModel.fromJson(response.data['data']['user']);
    } else {
      throw Exception(response.data['message'] ?? 'Fetching user data failed');
    }
  }

  @override
  Future<({UserModel user, String token})> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final response = await apiClient.post(
      ApiEndpoints.userCreate,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 201 && response.data['success'] == true) {
      final user = UserModel.fromJson(response.data['data']['result']);
      final token = response.data['accessToken'] as String;
      return (token: token, user: user);
    } else {
      throw Exception(response.data['message'] ?? 'Resister failed');
    }
  }

  @override
  Future<UserModel> updateAddress({
    required String address,
    required String city,
    required String postalCode,
  }) async {
    final response = await apiClient.patch(
      ApiEndpoints.userUpdateAddress,
      data: {'address': address, 'city': city, 'postalCode': postalCode},
    );
    if (response.statusCode == 200 && response.data['data']['result']) {
      return UserModel.fromJson(response.data['data']['result']);
    } else {
      throw Exception(response.data['message'] ?? 'user address update failed');
    }
  }

  @override
  Future<UserModel> updateProfile({
    required String phone,
    required String gender,
  }) async {
    final response = await apiClient.patch(
      ApiEndpoints.userUpdate,
      data: {'phone': phone, 'gender': gender},
    );
    if (response.statusCode == 200 && response.data['data']['result']) {
      return UserModel.fromJson(response.data['data']['result']);
    } else {
      throw Exception(response.data['message'] ?? 'user profile update failed');
    }
  }
}
