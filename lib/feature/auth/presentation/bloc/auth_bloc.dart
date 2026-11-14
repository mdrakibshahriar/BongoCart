import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:bongocart/feature/auth/domain/usecases/login_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final AuthRepository authRepository;
  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.authRepository,
  }) : super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatusEvent);
    on<LoginRequestEvent>(_onLoginRequested);
    on<RegisterRequestEvent>(_onRegisterRequested);
    on<UpdateAddressRequestEvent>(_onUpdateAddressRequested);
    on<LogoutRequestEvent>(_onLogoutRequested);
  }
  Future<void> _onCheckAuthStatusEvent(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    final result = await authRepository.getCurrentUser();
    result.fold(
      (failure) => emit(
        failure is AuthFailure
            ? Unauthenticated()
            : AuthCheckFailed(failure.message),
      ),
      (data) => emit(Authenticated(user: data.user, token: data.token)),
    );
  }

  Future<void> _onLoginRequested(
    LoginRequestEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (data) => emit(Authenticated(user: data.user, token: data.token)),
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequestEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await registerUseCase(
      RegisterParams(
        name: event.name,
        email: event.email,
        password: event.password,
        phone: event.phone,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (data) => emit(Authenticated(user: data.user, token: data.token)),
    );
  }

  Future<void> _onUpdateAddressRequested(
    UpdateAddressRequestEvent event,
    Emitter<AuthState> emit,
  ) async {
    if (state is Authenticated) {
      final current = state as Authenticated;
      final result = await authRepository.updateAddress(
        email: event.email,
        address: event.address,
        city: event.city,
        postalCode: event.postalCode,
      );
      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (updatedUser) =>
            emit(Authenticated(user: updatedUser, token: current.token)),
      );
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequestEvent event,
    Emitter<AuthState> emit,
  ) async {
    await authRepository.logout();
    emit(Unauthenticated());
  }
}
