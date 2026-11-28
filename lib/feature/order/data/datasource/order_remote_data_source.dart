import 'package:bongocart/core/constant/api_endpoints.dart';
import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/order/data/models/order_model.dart';
import 'package:bongocart/feature/order/data/models/order_response.dart';

abstract class OrderRemoteDataSource {
  Future<({OrderResponse orderResponse})> createOrder({
    required OrderModel orderModel,
  });

  Future<List<Map<String, dynamic>>> getOrders({required String email});
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final ApiClient apiClient;

  OrderRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<({OrderResponse orderResponse})> createOrder({
    required OrderModel orderModel,
  }) async {
    final response = await apiClient.post(
      ApiEndpoints.addOrder,
      data: orderModel.toJson(),
    );
    if (response.statusCode == 200 && response.data['success'] == true) {
      return (orderResponse: OrderResponse.fromJson(response.data));
    } else {
      throw Exception(
        response.data['message'] ?? "There is a problem creating order",
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getOrders({required String email}) async {
    final response = await apiClient.get(
      '${ApiEndpoints.getOrderList}/${Uri.encodeComponent(email)}',
    );
    if (response.statusCode != 200 || response.data['success'] != true) {
      throw Exception(response.data['message'] ?? 'Unable to load orders');
    }

    final dynamic payload = response.data['data'] ?? const [];
    if (payload is! List) return const [];

    return payload
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }
}
