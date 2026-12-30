import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProductRepository {
  Future<Either<Failure, ({List<ProductEntity> products, int total})>>
  getAllProduct({
    String? category,
    String? brand,
    int page = 1,
    int limit = 10,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  });

  Future<Either<Failure, ({List<ProductEntity> products})>> searchProduct({
    String? searchKeyword,
  });

  Future<Either<Failure, Unit>> addProduct(ProductEntity product);
  Future<Either<Failure, Unit>> updateProduct(ProductEntity product);
  Future<Either<Failure, Unit>> deleteProduct({required String id});
}
