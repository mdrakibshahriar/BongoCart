part of 'cart_bloc.dart';

sealed class CartState extends Equatable {
  const CartState();

  List<CartModel> get items => const [];
  int get totalItemCount => 0;
  double get subtotal => 0.0;
  double get shippingFee => 0.0;
  double get totalAmount => 0.0;

  @override
  List<Object?> get props => [];
}

final class CartInitial extends CartState {}

final class AddCartState extends CartState {
  @override
  final List<CartModel> items;

  const AddCartState({this.items = const []});

  @override
  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  @override
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  @override
  double get shippingFee => subtotal > 500 || subtotal == 0 ? 0.0 : 15.0;
  @override
  double get totalAmount => subtotal + shippingFee;

  @override
  List<Object?> get props => [items];
}

final class CartLoaded extends AddCartState {
  const CartLoaded({super.items = const []});
}

final class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}
