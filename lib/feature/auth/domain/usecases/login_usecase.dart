import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class LoginParams extends Equatable {
  final String email;
  final String password;
  const LoginParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class LoginUseCase {
  final AuthRepository authRepository;
  LoginUseCase(this.authRepository);
  Future<Either<Failure, ({UserEntity user, String token})>> call(
    LoginParams params,
  ) {
    return authRepository.login(email: params.email, password: params.password);
  }
}

class RegisterParams extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String password;

  const RegisterParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
  });
  @override
  List<Object?> get props => [firstName, lastName, email, password];
}

class RegisterUseCase {
  AuthRepository authRepository;
  RegisterUseCase(this.authRepository);
  Future<Either<Failure, ({UserEntity user, String token})>> call(
    RegisterParams params,
  ) {
    return authRepository.register(
      firstName: params.firstName,
      lastName: params.lastName,
      email: params.email,
      password: params.password,
    );
  }
}
