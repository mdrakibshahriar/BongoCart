class ApiEndpoints {
  // Update this to your active machine IP or domain
  //static const String baseUrl = 'http://localhost:3000';
  static const String baseUrl = 'http://10.0.2.2:3000/api/v1';

  // User Module
  static const String userCreate = '$baseUrl/user/user-create';
  static const String userLogin = '$baseUrl/user/user-login';
  static const String userGet = '$baseUrl/user/user-get'; // append /{email}
  static const String userUpdate = '$baseUrl/user/user-update';
  static const String userUpdateAddress = '$baseUrl/user/user-update-address';
  static const String adminUserAll = '$baseUrl/user/admin/user-all';

  // Product Module
  static const String products = '$baseUrl/products';
  static String productsDelete(String id) => '$baseUrl/products/$id';
  static const String productAdd = '$baseUrl/products/product-add';
  static const String productAddAll = '$baseUrl/products/product-add-all';
  static const String productUpdate = '$baseUrl/products/product-update';
  static const String topSelling = '$baseUrl/products/top-selling';
  static const String searchProducts = '$baseUrl/products/search';
  static const String productRelated = '$baseUrl/products/product-related';

  // Brand & Category
  static const String brand = '$baseUrl/brand';
  static const String brandAdd = '$baseUrl/brand/brand-add';
  static String brandDelete(String id) => '$baseUrl/brand/$id';
  static String brandUpdate(String id) => '$baseUrl/brand/$id';
  static const String category = '$baseUrl/category';
  static String categoryDelete(String id) => '$baseUrl/category/$id';
  static String categoryUpdate(String id) => '$baseUrl/category/$id';
  static const String categoryAdd = '$baseUrl/category/category-add';

  // Order & SSLCommerz
  static const String addOrder = '$baseUrl/order/add-order';
  static const String getOrderList =
      '$baseUrl/order/get-order-list'; // append /{email}
  static const String getOrderDetails = '$baseUrl/order/get-order-details';
  static const String updateDeliveryStatus = '$baseUrl/order/get-order-list';
  static const String paymentSuccess =
      '$baseUrl/order/payment-success'; // append /{tranId}
  static const String adminMonthlyOrder = '$baseUrl/order/admin/monthly-order';
  static const String adminMonthlyAddedProduct =
      '$baseUrl/order/admin/monthly-added-product';
  static const String adminGetOrderList = '$baseUrl/order/admin/get-order-list';

  // Review Module
  static const String reviewAdd = '$baseUrl/review/review-add';
  static const String reviewProduct =
      '$baseUrl/review/product'; // append /{productId}
  static const String reviewUser =
      '$baseUrl/review/user'; // append /{userId}/{userEmail}
  static const String reviewAll = '$baseUrl/review/reviews';
  static const String reviewUpdate = '$baseUrl/review/review-update';
  static const String reviewDelete =
      '$baseUrl/review/delete-rev'; // append /{userId}/{userEmail}/{revId}
}
