import 'package:bongocart/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:bongocart/feature/auth/data/models/user_model.dart';
import 'package:bongocart/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'login session is available to a new repository after restart',
    () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      final datasource = _FakeAuthRemoteDatasource();
      final repository = AuthRepositoryImpl(
        remoteDatasource: datasource,
        preferences: preferences,
      );

      final loginResult = await repository.login(
        email: 'test@example.com',
        password: 'password',
      );
      expect(loginResult.isRight(), isTrue);

      final restartedRepository = AuthRepositoryImpl(
        remoteDatasource: datasource,
        preferences: preferences,
      );
      final currentUserResult = await restartedRepository.getCurrentUser();

      expect(currentUserResult.isRight(), isTrue);
      expect(datasource.lastFetchedEmail, 'test@example.com');
      expect(
        currentUserResult.getRight().toNullable()?.token,
        'test-access-token',
      );
    },
  );
}

class _FakeAuthRemoteDatasource implements AuthRemoteDatasource {
  String? lastFetchedEmail;

  static const _user = UserModel(
    id: 'user-id',
    firstName: 'Test',
    lastName: 'User',
    email: 'test@example.com',
    role: 'User',
    phone: 0,
    address: '',
    city: '',
    postalCode: '',
    avatarUrl: '',
  );

  @override
  Future<({UserModel user, String token})> login({
    required String email,
    required String password,
  }) async => (user: _user, token: 'test-access-token');

  @override
  Future<UserModel> getUser(String email) async {
    lastFetchedEmail = email;
    return _user;
  }

  @override
  Future<({UserModel user, String token})> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async => (user: _user, token: 'test-access-token');

  @override
  Future<UserModel> updateAddress({
    required String email,
    required String address,
    required String city,
    required String postalCode,
  }) async => _user;
}
