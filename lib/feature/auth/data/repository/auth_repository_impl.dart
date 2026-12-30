import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;
  final SharedPreferences preferences;

  static const String tokenKey = 'CACHED_JWT_TOKEN';
  static const String userEmailKey = 'CACHED_USER_EMAIL';

  AuthRepositoryImpl({
    required this.remoteDatasource,
    required this.preferences,
  });

  @override
  Future<Either<Failure, ({UserEntity user, String token})>>
  getCurrentUser() async {
    try {
      final email = preferences.getString(userEmailKey);
      final token = preferences.getString(tokenKey);
      if (email == null || email.isEmpty || token == null || token.isEmpty) {
        return const Left(AuthFailure("No active session"));
      }
      final result = await remoteDatasource.getUser(email);
      return Right((user: result, token: token));
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await preferences.remove(tokenKey);
        await preferences.remove(userEmailKey);
        return const Left(AuthFailure('Your session has expired'));
      }
      return Left(ServerFailure(e.message ?? 'Unable to verify saved session'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ({UserEntity user, String token})>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await remoteDatasource.login(
        email: email,
        password: password,
      );
      await preferences.setString(tokenKey, result.token);
      await preferences.setString(userEmailKey, result.user.email);
      return Right(result);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<void> logout() async {
    await preferences.remove(tokenKey);
    await preferences.remove(userEmailKey);
  }

  @override
  Future<Either<Failure, ({UserEntity user, String token})>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final result = await remoteDatasource.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      await preferences.setString(tokenKey, result.token);
      await preferences.setString(userEmailKey, result.user.email);
      return Right(result);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateAddress({
    required String address,
    required String city,
    required String postalCode,
  }) async {
    try {
      final result = await remoteDatasource.updateAddress(
        address: address,
        city: city,
        postalCode: postalCode,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    required String phone,
    required String gender,
  }) async {
    try {
      final result = await remoteDatasource.updateProfile(
        phone: phone,
        gender: gender,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
