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
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String? phone;

  const RegisterRequestEvent({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    this.phone,
  });

  @override
  List<Object?> get props => [firstName, lastName, email, password, phone];
}

final class UpdateAddressRequestEvent extends AuthEvent {
  final String address;
  final String city;
  final String postalCode;

  const UpdateAddressRequestEvent({
    required this.address,
    required this.city,
    required this.postalCode,
  });
  @override
  List<Object?> get props => [address, city, postalCode];
}

final class UpdateProfileRequestEvent extends AuthEvent {
  final String phone;
  final String gender;

  const UpdateProfileRequestEvent({required this.gender, required this.phone});
  @override
  List<Object?> get props => [phone, gender];
}

final class LogoutRequestEvent extends AuthEvent {
  const LogoutRequestEvent();
}
