import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:bongocart/feature/auth/domain/usecases/login_usecase.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/auth/presentation/pages/auth_redirector.dart';
import 'package:bongocart/feature/auth/presentation/pages/login_page.dart';
import 'package:bongocart/feature/main_screen.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('routes a valid saved session to the main screen', (
    tester,
  ) async {
    final repository = _FakeAuthRepository(isAuthenticated: true);
    await tester.pumpWidget(_appFor(repository));
    await tester.pumpAndSettle();

    expect(repository.currentUserChecks, 1);
    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('routes a missing session to the login screen', (tester) async {
    final repository = _FakeAuthRepository(isAuthenticated: false);
    await tester.pumpWidget(_appFor(repository));
    await tester.pumpAndSettle();

    expect(repository.currentUserChecks, 1);
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('does not treat a server error as a signed-out session', (
    tester,
  ) async {
    final repository = _FakeAuthRepository(
      isAuthenticated: false,
      serverError: true,
    );
    await tester.pumpWidget(_appFor(repository));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Could not verify your saved session'),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });
}

Widget _appFor(AuthRepository repository) {
  return ScreenUtilInit(
    designSize: const Size(360, 690),
    child: BlocProvider(
      create: (_) => AuthBloc(
        loginUseCase: LoginUseCase(repository),
        registerUseCase: RegisterUseCase(repository),
        authRepository: repository,
      )..add(const CheckAuthStatusEvent()),
      child: MaterialApp(home: const AuthRedirector()),
    ),
  );
}

class _FakeAuthRepository implements AuthRepository {
  final bool isAuthenticated;
  final bool serverError;
  var currentUserChecks = 0;

  _FakeAuthRepository({
    required this.isAuthenticated,
    this.serverError = false,
  });

  static const _user = UserEntity(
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
  Future<Either<Failure, ({UserEntity user, String token})>>
  getCurrentUser() async {
    currentUserChecks++;
    if (serverError) {
      return const Left(ServerFailure('Server unavailable'));
    }
    return isAuthenticated
        ? (Right((user: _user, token: 'test-token')))
        : const Left(AuthFailure());
  }

  @override
  Future<Either<Failure, ({UserEntity user, String token})>> login({
    required String email,
    required String password,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> logout() async {}

  @override
  Future<Either<Failure, ({UserEntity user, String token})>> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, UserEntity>> updateAddress({
    required String email,
    required String address,
    required String city,
    required String postalCode,
  }) {
    throw UnimplementedError();
  }
}
