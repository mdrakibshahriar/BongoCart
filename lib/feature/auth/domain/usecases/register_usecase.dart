import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:bongocart/feature/auth/domain/usecases/login_usecase.dart';
import 'package:fpdart/fpdart.dart';

export 'login_usecase.dart' show RegisterParams;

class RegisterUseCase {
  final AuthRepository authRepository;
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
