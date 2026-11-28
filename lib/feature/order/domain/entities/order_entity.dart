import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final UserModel userModel;
  final List<CartModel> cartModel;

  const OrderEntity({required this.userModel, required this.cartModel});

  @override
  List<Object?> get props => [userModel, cartModel];
}
