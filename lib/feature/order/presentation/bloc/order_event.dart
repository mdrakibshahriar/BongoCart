part of 'order_bloc.dart';

sealed class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

final class CreateOrderEvent extends OrderEvent {
  final UserModel userData;
  final List<CartModel> cartItems;

  const CreateOrderEvent({required this.userData, required this.cartItems});

  @override
  List<Object?> get props => [userData, cartItems];
}

final class FetchOrdersEvent extends OrderEvent {
  final String email;

  const FetchOrdersEvent({required this.email});

  @override
  List<Object?> get props => [email];
}
