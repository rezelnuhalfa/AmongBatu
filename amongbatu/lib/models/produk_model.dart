import 'category_model.dart'; // Model Category

class ProdukModel {
  final int id;
  final String name;
  final String description;
  final int price;
  final Category category;
  final List<String> photos; // Misal list url foto produk

  ProdukModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.photos,
  });

  factory ProdukModel.fromJson(Map<String, dynamic> json) {
    var photosFromJson = <String>[];
    if (json['photos'] != null) {
      photosFromJson = List<String>.from(json['photos']);
    }
    return ProdukModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      category: Category.fromJson(json['category'] ?? {}),
      photos: photosFromJson,
    );
  }
}
