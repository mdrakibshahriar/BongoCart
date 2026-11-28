import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/brand/brand_model.dart';

abstract class BrandRemoteRepository {
  Future<({List<BrandModel> brands})> getBrands();
}

class BrandRemoteRepositoryImpl implements BrandRemoteRepository {
  final ApiClient apiClient;

  BrandRemoteRepositoryImpl({required this.apiClient});
  @override
  Future<({List<BrandModel> brands})> getBrands() async {
    final response = await apiClient.get(ApiEndpoints.brand);
    print(response.data);
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception("Failed to fetch brands");
    } else {
      final brands = (response.data['data'] as List<dynamic>)
          .map((b) => BrandModel.fromJson(b))
          .toList();
      return (brands: brands);
    }
  }
}
