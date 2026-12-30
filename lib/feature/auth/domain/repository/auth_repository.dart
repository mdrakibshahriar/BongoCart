import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthRepository {
  Future<Either<Failure, ({UserEntity user, String token})>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, ({UserEntity user, String token})>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
  Future<Either<Failure, ({UserEntity user, String token})>> getCurrentUser();
  Future<Either<Failure, UserEntity>> updateAddress({
    required String address,
    required String city,
    required String postalCode,
  });
  Future<Either<Failure, UserEntity>> updateProfile({
    required String phone,
    required String gender,
  });
  Future<void> logout();
}
