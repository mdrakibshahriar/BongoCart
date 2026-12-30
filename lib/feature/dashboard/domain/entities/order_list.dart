import 'package:equatable/equatable.dart';

class OrderListEntity extends Equatable {
  String id;
  List<Products> products;
  String totalAmount;
  bool paidStatus;
  String transactionId;
  String email;
  String deliveryStatus;
  String createdAt;
  String updatedAt;

  OrderListEntity({
    required this.id,
    required this.products,
    required this.totalAmount,
    required this.paidStatus,
    required this.transactionId,
    required this.email,
    required this.deliveryStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    products,
    totalAmount,
    paidStatus,
    transactionId,
    email,
    deliveryStatus,
    createdAt,
    updatedAt,
  ];
}

class Products extends Equatable {
  String id;
  String productName;
  double price;
  int sales;
  int availableQuantity;
  int quantity;

  Products({
    required this.id,
    required this.productName,
    required this.price,
    required this.sales,
    required this.availableQuantity,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    id,
    productName,
    price,
    sales,
    availableQuantity,
    quantity,
  ];
}
