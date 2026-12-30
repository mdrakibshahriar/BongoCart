import 'package:bongocart/feature/product/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.productName,
    required super.price,
    required super.oldPrice,
    required super.brand,
    required super.description,
    required super.imageUrl,
    required super.imageThree,
    required super.category,
    required super.ratings,
    required super.sales,
    required super.availableQuantity,
    required super.size,
    required super.averageRating,
    required super.ratingsQuantity,
    required super.v,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["_id"],
      productName: json["productName"],
      price: json["price"]?.toDouble(),
      oldPrice: json["old_price"]?.toDouble(),
      brand: json["brand"],
      description: json["description"],
      imageUrl: json["imageUrl"],
      imageThree: json["imageThree"],
      category: json["category"],
      ratings: json["ratings"]?.toDouble(),
      sales: json["sales"],
      availableQuantity: json["availableQuantity"],
      size: List<String>.from(json["size"].map((x) => x)),
      averageRating: json["averageRating"]?.toDouble(),
      ratingsQuantity: json["ratingsQuantity"],
      v: json["__v"],
      createdAt: DateTime.parse(json["createdAt"]),
      updatedAt: DateTime.parse(json["updatedAt"]),
    );
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      productName: entity.productName,
      price: entity.price,
      oldPrice: entity.oldPrice,
      brand: entity.brand,
      description: entity.description,
      imageUrl: entity.imageUrl,
      imageThree: entity.imageThree,
      category: entity.category,
      ratings: entity.ratings,
      sales: entity.sales,
      availableQuantity: entity.availableQuantity,
      size: entity.size,
      averageRating: entity.averageRating,
      ratingsQuantity: entity.ratingsQuantity,
      v: entity.v,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      //"_id": id,
      "productName": productName,
      "price": price,
      "old_price": oldPrice,
      "brand": brand,
      "description": description,
      "imageUrl": imageUrl,
      "imageThree": imageThree,
      "category": category,
      //"ratings": ratings,
      //"sales": sales,
      "availableQuantity": availableQuantity,
      "size": List<dynamic>.from(size.map((x) => x)),
      //"averageRating": averageRating,
      //"ratingsQuantity": ratingsQuantity,
      //"createdAt": createdAt.toIso8601String(),
      //"updatedAt": updatedAt.toIso8601String(),
    };
  }
}
