part of 'products_bloc.dart';

sealed class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

final class FetchProductEvent extends ProductsEvent {
  final String? category;
  final String? brand;
  final int page;
  final int limit;

  final String sortBy;
  final String sortOrder;

  const FetchProductEvent({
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

final class LoadMoreProductsEvent extends ProductsEvent {
  const LoadMoreProductsEvent();
}

final class SearchProductEvent extends ProductsEvent {
  final String? query;

  const SearchProductEvent({this.query});
  @override
  List<Object?> get props => [query];
}

final class AddProduct extends ProductsEvent {
  final ProductEntity product;

  const AddProduct({required this.product});

  @override
  List<Object?> get props => [product];
}

final class UpdateProduct extends ProductsEvent {
  final ProductEntity product;

  const UpdateProduct({required this.product});

  @override
  List<Object?> get props => [product];
}

final class DeleteProduct extends ProductsEvent {
  final String id;

  const DeleteProduct({required this.id});

  @override
  List<Object?> get props => [id];
}
