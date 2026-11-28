import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/category/cate_model.dart';

abstract class CategoryRemoteRepository {
  Future<({List<CateModel> cates})> getCates();
}

class CategoryRemoteRepositoryImpl implements CategoryRemoteRepository {
  final ApiClient apiClient;

  CategoryRemoteRepositoryImpl({required this.apiClient});
  @override
  Future<({List<CateModel> cates})> getCates() async {
    final response = await apiClient.get(ApiEndpoints.category);

    if (response.statusCode != 200 && response.data['success'] != true) {
      throw Exception("Failed to fetch brands");
    } else {
      final cates = (response.data['data'] as List<dynamic>)
          .map((b) => CateModel.fromJson(b))
          .toList();
      return (cates: cates);
    }
  }
}
