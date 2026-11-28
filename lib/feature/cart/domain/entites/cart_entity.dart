import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final ProductEntity product;
  final int quantity;

  const CartEntity({required this.product, required this.quantity});

  @override
  List<Object?> get props => [product, quantity];
}
