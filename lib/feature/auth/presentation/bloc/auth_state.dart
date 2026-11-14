part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthCheckFailed extends AuthState {
  final String message;

  const AuthCheckFailed(this.message);

  @override
  List<Object?> get props => [message];
}

final class Authenticated extends AuthState {
  final UserEntity user;
  final String token;
  const Authenticated({required this.user, required this.token});

  @override
  List<Object?> get props => [user, token];
}

final class Unauthenticated extends AuthState {}

final class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
  @override
  List<Object?> get props => [message];
}
