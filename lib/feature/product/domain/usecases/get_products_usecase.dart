import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class GetProductsParams extends Equatable {
  final String? category;
  final String? brand;
  final int page;
  final int limit;
  final String sortBy;
  final String sortOrder;

  const GetProductsParams({
    this.category,
    this.brand,
    this.page = 1,
    this.limit = 10,
    this.sortBy = 'createdAt',
    this.sortOrder = 'desc',
  });

  @override
  List<Object?> get props => [category, brand, page, limit, sortBy, sortOrder];
}

class GetProductsUseCase {
  final ProductRepository productRepository;

  GetProductsUseCase({required this.productRepository});

  Future<Either<Failure, ({List<ProductEntity> products, int total})>> call(
    GetProductsParams params,
  ) {
    return productRepository.getAllProduct(
      category: params.category,
      brand: params.brand,
      page: params.page,
      limit: params.limit,
      sortBy: params.sortBy,
      sortOrder: params.sortOrder,
    );
  }
}
