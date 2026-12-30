import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String gender;
  final String role;
  final int phone;
  final String address;
  final String city;
  final String postalCode;
  final String avatarUrl;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.role,
    required this.phone,
    required this.address,
    required this.city,
    required this.postalCode,
    required this.avatarUrl,
  });

  bool get isAdmin => role == 'Admin';

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    gender,
    role,
    phone,
    address,
    city,
    postalCode,
    avatarUrl,
  ];
}
