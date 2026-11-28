import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/order_response.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:bongocart/feature/order/domain/repository/order_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class CreateOrderParams extends Equatable {
  final UserModel userData;
  final List<CartModel> cartItems;

  const CreateOrderParams({required this.userData, required this.cartItems});

  @override
  List<Object?> get props => [userData, cartItems];
}

class CreateOrderUsecase {
  final OrderRepository orderRepository;

  const CreateOrderUsecase({required this.orderRepository});
  Future<Either<Failure, ({OrderResponse orderResponse})>> call(
    CreateOrderParams params,
  ) {
    return orderRepository.createOrder(
      userData: params.userData,
      cartItems: params.cartItems,
    );
  }
}
