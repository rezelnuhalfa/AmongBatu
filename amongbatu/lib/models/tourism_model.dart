class Tourism {
  final int id;
  final int? userId;
  final int categoryId;
  final String name;
  final String? phone;
  final String description;
  final String address;
  final String map;
  final String createdAt;
  final String updatedAt;
  final Category category;
  final List<Photo> photos;

  Tourism({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.name,
    this.phone,
    required this.description,
    required this.address,
    required this.map,
    required this.createdAt,
    required this.updatedAt,
    required this.category,
    required this.photos,
  });

  factory Tourism.fromJson(Map<String, dynamic> json) {
    return Tourism(
      id: json['id'],
      userId: json['user_id'],
      categoryId: json['category_id'],
      name: json['name'] ?? '',
      phone: json['phone'],
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      map: json['map'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      category: Category.fromJson(json['category']),
      photos: (json['photos'] as List? ?? [])
          .map((p) => Photo.fromJson(p))
          .toList(),
    );
  }
}

class Category {
  final int id;
  final String name;
  final String type;
  final String createdAt;
  final String updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class Photo {
  final int id;
  final int tourismId;
  final String file;
  final String createdAt;
  final String updatedAt;

  /// URL foto langsung berdasarkan ID
  String get fullUrl => 'https://among-api.batukota.go.id/api/photos/$id';

  Photo({
    required this.id,
    required this.tourismId,
    required this.file,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      tourismId: json['tourism_id'],
      file: json['file'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
