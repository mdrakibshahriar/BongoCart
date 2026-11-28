import 'package:bongocart/feature/order/domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({required super.userModel, required super.cartModel});

  Map<String, dynamic> toJson() => {
    "user": userModel.toJson(),
    "cartProducts": cartModel.map((cart) => cart.toJson()).toList(),
  };
}
