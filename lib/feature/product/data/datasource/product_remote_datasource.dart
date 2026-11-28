import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/product/data/models/product_model.dart';

abstract class ProductRemoteDatasource {
  Future<({List<ProductModel> products, int total})> getAllProduct({
    String? category,
    String? brand,
    int page = 1,
    int limit = 10,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  });

  Future<({List<ProductModel> products})> searchProduct({
    String? searchKeyword,
  });
}

class ProductRemoteDatasourceImpl extends ProductRemoteDatasource {
  final ApiClient apiClient;
  ProductRemoteDatasourceImpl({required this.apiClient});

  @override
  Future<({List<ProductModel> products, int total})> getAllProduct({
    String? category,
    String? brand,
    int page = 1,
    int limit = 10,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
      'sortBy': sortBy,
      'sortOrder': sortOrder,
    };
    if (category != null) queryParams['category'] = category;
    if (brand != null) queryParams['brand'] = brand;
    final response = await apiClient.get(
      ApiEndpoints.products,
      queryParameters: queryParams,
      requiresAuth: false,
    );
    //print("get res ${response.data}");
    if (response.statusCode == 200 && response.data['success'] == true) {
      final productList = (response.data['data']['products'] as List<dynamic>)
          .map((p) => ProductModel.fromJson(p))
          .toList();
      final total = response.data['data']['meta']['total'] as int;
      return (products: productList, total: total);
    } else {
      throw Exception("Failed to fetch products");
    }
  }

  @override
  Future<({List<ProductModel> products})> searchProduct({
    String? searchKeyword,
  }) async {
    final query = {'searchKeyword': searchKeyword?.trim()};
    final response = await apiClient.get(
      ApiEndpoints.searchProducts,
      queryParameters: query,
      requiresAuth: false,
    );
    //print("search res ${response.data}");
    if (response.statusCode == 200 && response.data['success'] == true) {
      final productList = (response.data['data'] as List<dynamic>)
          .map((p) => ProductModel.fromJson(p))
          .toList();
      // print(productList);
      return (products: productList);
    } else {
      throw Exception("Failed to search products");
    }
  }
}
