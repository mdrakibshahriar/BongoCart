import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.role,
    required super.phone,
    required super.address,
    required super.city,
    required super.postalCode,
    required super.avatarUrl,
    required super.gender,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      gender: json["gender"] ?? '',
      role: json['role'] ?? 'User',
      phone: json['phone'] ?? 0,
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      postalCode: json['postalCode'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'gender': gender,
      'role': role,
      'phone': phone,
      'address': address,
      'city': city,
      'postalCode': postalCode,
      'avatarUrl': avatarUrl,
    };
  }
}
