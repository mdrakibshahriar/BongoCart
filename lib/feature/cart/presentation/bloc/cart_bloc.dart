import 'dart:async';
import 'package:bongocart/feature/cart/data/models/cart_model.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartQuantityEvent>(_onUpdateCartQuantity);
    on<ClearCartEvent>(_onClearCart);
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    if (event.quantity <= 0) {
      emit(const CartError('Quantity must be greater than 0'));
      return;
    }

    final updatedItems = _upsertItem(
      state.items,
      event.product,
      event.quantity,
    );
    emit(CartLoaded(items: updatedItems));
  }

  Future<void> _onUpdateCartQuantity(
    UpdateCartQuantityEvent event,
    Emitter<CartState> emit,
  ) async {
    final currentItems = List<CartModel>.from(state.items);
    final index = currentItems.indexWhere(
      (item) => item.product.id == event.productId,
    );

    if (index == -1) {
      emit(const CartError('Product not found in cart'));
      return;
    }

    final updatedItems = List<CartModel>.from(currentItems);
    if (event.quantity <= 0) {
      updatedItems.removeAt(index);
    } else {
      updatedItems[index] = updatedItems[index].copyWith(
        quantity: event.quantity,
      );
    }

    emit(CartLoaded(items: updatedItems));
  }

  Future<void> _onClearCart(
    ClearCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartLoaded(items: []));
  }

  List<CartModel> _upsertItem(
    List<CartModel> currentItems,
    ProductEntity product,
    int quantity,
  ) {
    final items = List<CartModel>.from(currentItems);
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      items.add(CartModel(product: product, quantity: quantity));
      return items;
    }

    final existingItem = items[index];
    items[index] = existingItem.copyWith(
      quantity: existingItem.quantity + quantity,
    );
    return items;
  }
}
