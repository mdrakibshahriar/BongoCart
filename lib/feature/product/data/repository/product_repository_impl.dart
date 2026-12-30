import 'dart:io';

import 'package:bongocart/core/error/exception.dart';
import 'package:bongocart/core/error/failure.dart';
import 'package:bongocart/feature/product/data/datasource/product_remote_datasource.dart';
import 'package:bongocart/feature/product/data/models/product_model.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:fpdart/fpdart.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource remoteDatasource;

  ProductRepositoryImpl({required this.remoteDatasource});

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
    try {
      final products = await remoteDatasource.getAllProduct(
        category: category,
        brand: brand,
        page: page,
        limit: limit,
        sortBy: sortBy,
        sortOrder: sortOrder,
      );
      return Right(products);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ({List<ProductEntity> products})>> searchProduct({
    String? searchKeyword,
  }) async {
    try {
      final products = await remoteDatasource.searchProduct(
        searchKeyword: searchKeyword,
      );
      return Right(products);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> addProduct(ProductEntity product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      await remoteDatasource.addProduct(product: productModel);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProduct({required String id}) async {
    try {
      await remoteDatasource.deleteProduct(id: id);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateProduct(ProductEntity product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      await remoteDatasource.updateProduct(product: productModel);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
