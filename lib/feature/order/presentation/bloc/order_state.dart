part of 'order_bloc.dart';

sealed class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

final class OrderInitial extends OrderState {}

final class OrderLoading extends OrderState {}

final class OrderCreated extends OrderState {
  final OrderResponse orderResponse;

  const OrderCreated({required this.orderResponse});
  @override
  List<Object?> get props => [orderResponse];
}

final class OrderError extends OrderState {
  final String message;

  const OrderError(this.message);
  @override
  List<Object?> get props => [message];
}

final class OrdersLoading extends OrderState {}

final class OrdersLoaded extends OrderState {
  final List<Map<String, dynamic>> orders;

  const OrdersLoaded({required this.orders});

  @override
  List<Object?> get props => [orders];
}
