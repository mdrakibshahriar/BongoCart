import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/order/data/datasource/order_remote_data_source.dart';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/order_model.dart';
import 'package:bongocart/feature/order/data/models/order_response.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:bongocart/feature/order/domain/repository/order_repository.dart';
import 'package:fpdart/fpdart.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  const OrderRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ({OrderResponse orderResponse})>> createOrder({
    required UserModel userData,
    required List<CartModel> cartItems,
  }) async {
    try {
      final result = await remoteDataSource.createOrder(
        orderModel: OrderModel(userModel: userData, cartModel: cartItems),
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getOrders({
    required String email,
  }) async {
    try {
      final result = await remoteDataSource.getOrders(email: email);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
