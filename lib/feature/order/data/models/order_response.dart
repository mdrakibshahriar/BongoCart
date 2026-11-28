class OrderResponse {
  final bool success;
  final int statusCode;
  final String message;
  final bool payment;
  final String url;

  OrderResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.payment,
    required this.url,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) => OrderResponse(
    success: json["success"],
    statusCode: json["statusCode"],
    message: json["message"],
    payment: json["payment"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "statusCode": statusCode,
    "message": message,
    "payment": payment,
    "url": url,
  };
}
