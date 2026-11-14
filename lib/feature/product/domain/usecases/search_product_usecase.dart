import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class SearchProductsParams extends Equatable {
  final String? searchKeyword;

  const SearchProductsParams({this.searchKeyword});

  @override
  List<Object?> get props => [searchKeyword];
}

class SearchProductUseCase {
  final ProductRepository productRepository;

  SearchProductUseCase({required this.productRepository});
  Future<Either<Failure, ({List<ProductEntity> products})>> call(
    SearchProductsParams params,
  ) {
    return productRepository.searchProduct(searchKeyword: params.searchKeyword);
  }
}
