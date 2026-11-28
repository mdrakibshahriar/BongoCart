import 'package:bongocart/feature/order/domain/entities/cart_entity.dart';

class CartModel extends CartEntity {
  const CartModel({
    required super.id,
    required super.productName,
    required super.imageUrl,
    required super.price,
    required super.sales,
    required super.availableQuantity,
    required super.quantity,
  });
  Map<String, dynamic> toJson() => {
    "_id": id,
    "productName": productName,
    "imageUrl": imageUrl,
    "price": price,
    "sales": sales,
    "availableQuantity": availableQuantity,
    "quantity": quantity,
  };
}
