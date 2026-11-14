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

  const ProductLoaded({required this.products, this.total});

  @override
  List<Object?> get props => [products];
}

final class ProductError extends ProductsState {
  final String message;

  const ProductError(this.message);
  @override
  List<Object?> get props => [message];
}
