import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/order_response.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class OrderRepository {
  Future<Either<Failure, ({OrderResponse orderResponse})>> createOrder({
    required UserModel userData,
    required List<CartModel> cartItems,
  });

  Future<Either<Failure, List<Map<String, dynamic>>>> getOrders({
    required String email,
  });
}
