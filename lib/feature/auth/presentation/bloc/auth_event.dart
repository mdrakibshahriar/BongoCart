part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class CheckAuthStatusEvent extends AuthEvent {
  const CheckAuthStatusEvent();
}

final class LoginRequestEvent extends AuthEvent {
  final String email;
  final String password;
  const LoginRequestEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

final class RegisterRequestEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String? phone;

  const RegisterRequestEvent({
    required this.name,
    required this.email,
    required this.password,
    this.phone,
  });

  @override
  List<Object?> get props => [name, email, password, phone];
}

final class UpdateAddressRequestEvent extends AuthEvent {
  final String email;
  final String address;
  final String city;
  final String postalCode;

  const UpdateAddressRequestEvent({
    required this.email,
    required this.address,
    required this.city,
    required this.postalCode,
  });
  @override
  List<Object?> get props => [email, address, city, postalCode];
}

final class LogoutRequestEvent extends AuthEvent {
  const LogoutRequestEvent();
}
