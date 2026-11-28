part of 'products_bloc.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

final class ProductsInitial extends ProductsState {}

final class ProductLoading extends ProductsState {}

final class ProductLoaded extends ProductsState {
  final List<ProductEntity> products;
  final int? total;
  final int currentPage;
  final int limit;
  final bool hasMore;
  final bool isLoadingMore;
  final String? loadMoreError;
  final String? category;
  final String? brand;
  final String sortBy;
  final String sortOrder;

  const ProductLoaded({
    required this.products,
    this.total,
    this.currentPage = 1,
    this.limit = 10,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.loadMoreError,
    this.category,
    this.brand,
    this.sortBy = 'createdAt',
    this.sortOrder = 'desc',
  });

  ProductLoaded copyWith({
    List<ProductEntity>? products,
    int? total,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    String? loadMoreError,
    bool clearLoadMoreError = false,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      total: total ?? this.total,
      currentPage: currentPage ?? this.currentPage,
      limit: limit,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreError: clearLoadMoreError
          ? null
          : loadMoreError ?? this.loadMoreError,
      category: category,
      brand: brand,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  @override
  List<Object?> get props => [
    products,
    total,
    currentPage,
    limit,
    hasMore,
    isLoadingMore,
    loadMoreError,
    category,
    brand,
    sortBy,
    sortOrder,
  ];
}

final class ProductError extends ProductsState {
  final String message;

  const ProductError(this.message);
  @override
  List<Object?> get props => [message];
}
