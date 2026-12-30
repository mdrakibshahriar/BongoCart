import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/category/cate_model.dart';

abstract class CategoryRemoteRepository {
  Future<({List<CateModel> cates})> getCates();
  Future<void> addCate({required String name, required String imageUrl});
  Future<void> updateCate({
    required String id,
    required String name,
    required String imageUrl,
  });
  Future<void> deleteCate({required String id});
}

class CategoryRemoteRepositoryImpl implements CategoryRemoteRepository {
  final ApiClient apiClient;

  CategoryRemoteRepositoryImpl({required this.apiClient});
  @override
  Future<({List<CateModel> cates})> getCates() async {
    final response = await apiClient.get(ApiEndpoints.category);

    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception("Failed to fetch Categories");
    } else {
      final cates = (response.data['data'] as List<dynamic>)
          .map((b) => CateModel.fromJson(b))
          .toList();
      return (cates: cates);
    }
  }

  @override
  Future<void> addCate({required String name, required String imageUrl}) async {
    final response = await apiClient.post(
      ApiEndpoints.categoryAdd,
      data: {"category": name, "categoryImg": imageUrl},
    );
    if (response.statusCode != 200 && response.data['success'] == false) {
      throw Exception(response.data["message"] ?? "Failed to add new Category");
    }
  }

  @override
  Future<void> deleteCate({required String id}) async {
    final response = await apiClient.delete(ApiEndpoints.categoryDelete(id));
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception(response.data['message'] ?? "Failed to delete Category");
    }
  }

  @override
  Future<void> updateCate({
    required String id,
    required String name,
    required String imageUrl,
  }) async {
    final response = await apiClient.patch(
      ApiEndpoints.categoryUpdate(id),
      data: {"category": name, "categoryImg": imageUrl},
    );
    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception(response.data['message'] ?? "Failed to update Category");
    }
  }
}
