import 'dart:async';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/order_response.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:bongocart/feature/order/domain/repository/order_repository.dart';
import 'package:bongocart/feature/order/domain/usecases/create_order_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final CreateOrderUsecase orderUsecase;
  final OrderRepository repository;
  OrderBloc({required this.orderUsecase, required this.repository})
    : super(OrderInitial()) {
    on<CreateOrderEvent>(_onCreateOrderRequested);
    on<FetchOrdersEvent>(_onFetchOrdersRequested);
  }

  Future<void> _onCreateOrderRequested(
    CreateOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrderLoading());
    final result = await orderUsecase(
      CreateOrderParams(userData: event.userData, cartItems: event.cartItems),
    );
    result.fold(
      (l) => emit(OrderError(l.message)),
      (r) => emit(OrderCreated(orderResponse: r.orderResponse)),
    );
  }

  Future<void> _onFetchOrdersRequested(
    FetchOrdersEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrdersLoading());
    final result = await repository.getOrders(email: event.email);
    result.fold(
      (failure) => emit(OrderError(failure.message)),
      (orders) => emit(OrdersLoaded(orders: orders)),
    );
  }
}
