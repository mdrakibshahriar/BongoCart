import 'dart:async';
import 'package:bongocart/feature/product/data/models/product_model.dart';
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
  int _requestId = 0;

  ProductsBloc({
    required this.productsUseCase,
    required this.searchProductUseCase,
    required this.productRepository,
  }) : super(ProductsInitial()) {
    on<FetchProductEvent>(_onProductsRequested);
    on<LoadMoreProductsEvent>(_onLoadMoreProductsRequested);
    on<SearchProductEvent>(_onSearchProductRequested);
    on<AddProduct>(_onAddProduct);
    on<UpdateProduct>(_onUpdateProduct);
    on<DeleteProduct>(_onDeleteProduct);
  }

  Future<void> _onProductsRequested(
    FetchProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final requestId = ++_requestId;
    emit(ProductLoading());
    final products = await productsUseCase(
      GetProductsParams(
        category: event.category == 'all' ? null : event.category,
        brand: event.brand,
        page: event.page,
        limit: event.limit,
        sortBy: event.sortBy,
        sortOrder: event.sortOrder,
      ),
    );
    if (requestId != _requestId) return;
    products.fold(
      (failure) => emit(ProductError(failure.message)),
      (data) => emit(
        ProductLoaded(
          products: data.products,
          total: data.total,
          currentPage: event.page,
          limit: event.limit,
          hasMore:
              data.products.isNotEmpty && data.products.length < data.total,
          category: event.category,
          brand: event.brand,
          sortBy: event.sortBy,
          sortOrder: event.sortOrder,
        ),
      ),
    );
  }

  Future<void> _onLoadMoreProductsRequested(
    LoadMoreProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ProductLoaded ||
        !currentState.hasMore ||
        currentState.isLoadingMore) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true, clearLoadMoreError: true));
    final requestId = _requestId;
    final nextPage = currentState.currentPage + 1;
    final result = await productsUseCase(
      GetProductsParams(
        category: currentState.category == 'all' ? null : currentState.category,
        brand: currentState.brand,
        page: nextPage,
        limit: currentState.limit,
        sortBy: currentState.sortBy,
        sortOrder: currentState.sortOrder,
      ),
    );
    if (requestId != _requestId) return;
    result.fold(
      (failure) => emit(
        currentState.copyWith(
          isLoadingMore: false,
          loadMoreError: failure.message,
        ),
      ),
      (data) {
        final products = [...currentState.products, ...data.products];
        emit(
          currentState.copyWith(
            products: products,
            total: data.total,
            currentPage: nextPage,
            hasMore: data.products.isNotEmpty && products.length < data.total,
            isLoadingMore: false,
            clearLoadMoreError: true,
          ),
        );
      },
    );
  }

  Future<void> _onSearchProductRequested(
    SearchProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final query = event.query?.trim() ?? '';
    if (query.isEmpty) {
      add(FetchProductEvent());
      return;
    }
    final requestId = ++_requestId;
    emit(ProductLoading());
    final products = await searchProductUseCase(
      SearchProductsParams(searchKeyword: query),
    );
    if (requestId != _requestId) return;
    products.fold(
      (l) => emit(ProductError(l.message)),
      (r) => emit(ProductLoaded(products: r.products)),
    );
  }

  Future<void> _onAddProduct(
    AddProduct event,
    Emitter<ProductsState> emit,
  ) async {
    if (state is! ProductLoaded) return;

    final currentState = state as ProductLoaded;

    if (currentState.isAdding) return;

    emit(
      currentState.copyWith(
        isAdding: true,
        clearOperationError: true,
        clearOperationSuccess: true,
      ),
    );
    final result = await productRepository.addProduct(event.product);
    final latestState = state as ProductLoaded;

    result.fold(
      (failure) {
        emit(
          latestState.copyWith(
            isAdding: false,
            operationError: failure.message,
          ),
        );
      },
      (_) {
        emit(
          latestState.copyWith(
            isAdding: false,
            operationSuccess: "Product added Successfully",
          ),
        );
        add(FetchProductEvent());
      },
    );
  }

  Future<void> _onUpdateProduct(
    UpdateProduct event,
    Emitter<ProductsState> emit,
  ) async {
    if (state is! ProductLoaded) return;

    final currentState = state as ProductLoaded;

    if (currentState.isUpdating) return;

    emit(
      currentState.copyWith(
        isUpdating: true,
        clearOperationError: true,
        clearOperationSuccess: true,
      ),
    );
    final result = await productRepository.updateProduct(event.product);
    final latestState = state as ProductLoaded;

    result.fold(
      (failure) {
        emit(
          latestState.copyWith(
            isUpdating: false,
            operationError: failure.message,
          ),
        );
      },
      (_) {
        final updatedProducts = latestState.products.map((product) {
          return product.id == event.product.id ? event.product : product;
        }).toList();
      },
    );
    emit(
      latestState.copyWith(
        isUpdating: false,
        operationSuccess: "Product updated successfully",
      ),
    );
  }

  Future<void> _onDeleteProduct(
    DeleteProduct event,
    Emitter<ProductsState> emit,
  ) async {
    if (state is! ProductLoaded) return;

    final currentState = state as ProductLoaded;

    if (currentState.isDeleting) return;

    emit(
      currentState.copyWith(
        isDeleting: true,
        clearOperationError: true,
        clearOperationSuccess: true,
      ),
    );

    try {
      await productRepository.deleteProduct(id: event.id);

      final latestState = state as ProductLoaded;

      final updatedProducts = latestState.products
          .where((product) => product.id != event.id)
          .toList();

      emit(
        latestState.copyWith(
          products: updatedProducts,
          total: latestState.total == null
              ? null
              : (latestState.total! - 1).clamp(0, latestState.total!),
          isDeleting: false,
          operationSuccess: 'Product deleted successfully',
        ),
      );
    } catch (e) {
      final latestState = state as ProductLoaded;

      emit(
        latestState.copyWith(isDeleting: false, operationError: e.toString()),
      );
    }
  }
}
