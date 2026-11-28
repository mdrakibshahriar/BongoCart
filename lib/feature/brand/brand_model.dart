class BrandModel {
  final String id;
  final String name;
  final String imageUrl;

  BrandModel({required this.id, required this.name, required this.imageUrl});

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: (json['_id'] ?? '').toString(),
      name: (json['brand'] ?? '').toString(),
      imageUrl: (json['brandImg'] ?? '').toString(),
    );
  }
}
