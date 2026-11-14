import 'dart:async';
import 'package:bongocart/feature/product/domain/usecases/search_product_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:bongocart/feature/product/domain/usecases/get_products_usecase.dart';
import 'package:equatable/equatable.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProductsUseCase productsUseCase;
  final SearchProductUseCase searchProductUseCase;
  final ProductRepository productRepository;
  ProductsBloc({
    required this.productsUseCase,
    required this.searchProductUseCase,
    required this.productRepository,
  }) : super(ProductsInitial()) {
    on<FetchProductEvent>(_onProductsRequested);
    on<SearchProductEvent>(_onSearchProductRequested);
  }

  Future<void> _onProductsRequested(
    FetchProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductLoading());
    final products = await productsUseCase(
      GetProductsParams(
        category: event.category == 'all' ? null : event.category,
        brand: event.brand,
        page: event.page,
        sortBy: event.sortBy,
        sortOrder: event.sortOrder,
      ),
    );
    products.fold(
      (failure) => emit(ProductError(failure.message)),
      (data) => emit(ProductLoaded(products: data.products, total: data.total)),
    );
  }

  Future<void> _onSearchProductRequested(
    SearchProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.query!.isEmpty) {
      add(FetchProductEvent());
      return;
    }
    emit(ProductLoading());
    final products = await searchProductUseCase(
      SearchProductsParams(searchKeyword: event.query),
    );
    products.fold(
      (l) => emit(ProductError(l.message)),
      (r) => emit(ProductLoaded(products: r.products)),
    );
  }
}
