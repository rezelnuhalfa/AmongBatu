// models/emergencymodels.dart
class Category {
  final int id;
  final String name;
  final String type;

  Category({
    required this.id,
    required this.name,
    required this.type,
  });

  factory Category.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Category(id: 0, name: 'Unknown', type: '');
    }
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      type: json['type'] ?? '',
    );
  }
}

class Photo {
  final int id;
  final String path;

  Photo({
    required this.id,
    required this.path,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'] ?? 0,
      path: json['path'] ?? '',
    );
  }

  // Getter URL foto berdasarkan id
  String get photoUrl => "https://among-api.batukota.go.id/api/photos/$id";
}

class EmergencyContact {
  final int id;
  final String name;
  final String description;
  final String address;
  final String phone;
  final String map;
  final Category category;
  final List<Photo> photos;

  EmergencyContact({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    required this.map,
    required this.category,
    required this.photos,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    var photosJson = json['photos'];
    List<Photo> photosList = [];
    if (photosJson != null && photosJson is List) {
      photosList = photosJson.map((e) => Photo.fromJson(e)).toList();
    }

    return EmergencyContact(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      map: json['map'] ?? '',
      category: Category.fromJson(json['category']),
      photos: photosList,
    );
  }
}
