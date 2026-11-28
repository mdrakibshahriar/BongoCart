import 'package:bongocart/feature/cart/domain/entites/cart_entity.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';

class CartModel extends CartEntity {
  const CartModel({required super.product, required super.quantity});

  double get totalPrice => product.price * quantity;

  CartModel copyWith({ProductEntity? product, int? quantity}) {
    return CartModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
