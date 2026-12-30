import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/brand/brand_model.dart';

abstract class BrandRemoteRepository {
  Future<({List<BrandModel> brands})> getBrands();
  Future<void> addBrand({required String name, required String imageUrl});
  Future<void> updateBrand({
    required String id,
    required String name,
    required String imageUrl,
  });
  Future<void> deleteBrand({required String id});
}

class BrandRemoteRepositoryImpl implements BrandRemoteRepository {
  final ApiClient apiClient;

  BrandRemoteRepositoryImpl({required this.apiClient});
  @override
  Future<({List<BrandModel> brands})> getBrands() async {
    final response = await apiClient.get(ApiEndpoints.brand);
    //print(response.data);
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception("Failed to fetch brands");
    } else {
      final brands = (response.data['data'] as List<dynamic>)
          .map((b) => BrandModel.fromJson(b))
          .toList();
      return (brands: brands);
    }
  }

  @override
  Future<void> addBrand({
    required String name,
    required String imageUrl,
  }) async {
    final response = await apiClient.post(
      ApiEndpoints.brandAdd,
      data: {"brand": name, "brandImg": imageUrl},
    );
    if (response.statusCode != 200 && response.data['success'] == false) {
      throw Exception(response.data["message"] ?? "Failed to add new brand");
    }
  }

  @override
  Future<void> deleteBrand({required String id}) async {
    final response = await apiClient.delete(ApiEndpoints.brandDelete(id));
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception(response.data['message'] ?? "Failed to delete brand");
    }
  }

  @override
  Future<void> updateBrand({
    required String id,
    required String name,
    required String imageUrl,
  }) async {
    final response = await apiClient.patch(
      ApiEndpoints.brandUpdate(id),
      data: {"brand": name, "brandImg": imageUrl},
    );
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception(response.data['message'] ?? "Failed to update brand");
    }
  }
}
