import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String productName;
  final double price;
  final double? oldPrice;
  final String brand;
  final String description;
  final String imageUrl;
  final String? imageThree;
  final String category;
  final double? ratings;
  final int sales;
  final int availableQuantity;
  final List<String> size;
  final double averageRating;
  final int ratingsQuantity;
  final int v;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProductEntity({
    required this.id,
    required this.productName,
    required this.price,
    required this.oldPrice,
    required this.brand,
    required this.description,
    required this.imageUrl,
    required this.imageThree,
    required this.category,
    required this.ratings,
    required this.sales,
    required this.availableQuantity,
    required this.size,
    required this.averageRating,
    required this.ratingsQuantity,
    required this.v,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    productName,
    price,
    oldPrice,
    brand,
    description,
    imageUrl,
    imageThree,
    category,
    ratings,
    sales,
    availableQuantity,
    size,
    averageRating,
    ratingsQuantity,
    v,
    createdAt,
    updatedAt,
  ];
}
