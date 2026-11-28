import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:bongocart/feature/product/domain/usecases/get_products_usecase.dart';
import 'package:bongocart/feature/product/domain/usecases/search_product_usecase.dart';
import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  test('loads next page and appends products until total is reached', () async {
    final repository = _PaginatedProductRepository();
    final bloc = ProductsBloc(
      productsUseCase: GetProductsUseCase(productRepository: repository),
      searchProductUseCase: SearchProductUseCase(productRepository: repository),
      productRepository: repository,
    );
    addTearDown(bloc.close);

    final firstPageFuture = bloc.stream.firstWhere(
      (state) => state is ProductLoaded,
    );
    bloc.add(const FetchProductEvent(limit: 2));
    final firstPage = await firstPageFuture as ProductLoaded;

    expect(firstPage.products.map((product) => product.id), [
      'first',
      'second',
    ]);
    expect(firstPage.currentPage, 1);
    expect(firstPage.hasMore, isTrue);

    final secondPageFuture = bloc.stream.firstWhere(
      (state) =>
          state is ProductLoaded &&
          state.currentPage == 2 &&
          !state.isLoadingMore,
    );
    bloc.add(const LoadMoreProductsEvent());
    final secondPage = await secondPageFuture as ProductLoaded;

    expect(secondPage.products.map((product) => product.id), [
      'first',
      'second',
      'third',
    ]);
    expect(secondPage.hasMore, isFalse);
    expect(repository.requestedPages, [1, 2]);
  });
}

class _PaginatedProductRepository implements ProductRepository {
  final List<int> requestedPages = [];

  @override
  Future<Either<Failure, ({List<ProductEntity> products, int total})>>
  getAllProduct({
    String? category,
    String? brand,
    int page = 1,
    int limit = 10,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  }) async {
    requestedPages.add(page);
    return Right((
      products: page == 1
          ? [_product('first'), _product('second')]
          : [_product('third')],
      total: 3,
    ));
  }

  @override
  Future<Either<Failure, ({List<ProductEntity> products})>> searchProduct({
    String? searchKeyword,
  }) async => Right((products: []));
}

ProductEntity _product(String id) {
  final date = DateTime(2026);
  return ProductEntity(
    id: id,
    productName: id,
    price: 1,
    oldPrice: null,
    brand: 'Brand',
    description: '',
    imageUrl: '',
    imageThree: null,
    category: 'category',
    ratings: null,
    sales: 0,
    availableQuantity: 1,
    size: const [],
    averageRating: 0,
    ratingsQuantity: 0,
    v: 0,
    createdAt: date,
    updatedAt: date,
  );
}
