class CateModel {
  final String id;
  final String name;
  final String imageUrl;

  CateModel({required this.id, required this.name, required this.imageUrl});

  factory CateModel.fromJson(Map<String, dynamic> json) {
    return CateModel(
      id: (json['_id'] ?? '').toString(),
      name: (json['category'] ?? '').toString(),
      imageUrl: (json['categoryImg'] ?? '').toString(),
    );
  }
}
