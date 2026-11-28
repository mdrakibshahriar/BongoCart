import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final String id;
  final String productName;
  final String imageUrl;
  final double price;
  final int sales;
  final int availableQuantity;
  final int quantity;

  const CartEntity({
    required this.id,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.sales,
    required this.availableQuantity,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    id,
    productName,
    imageUrl,
    price,
    sales,
    availableQuantity,
    quantity,
  ];
}
