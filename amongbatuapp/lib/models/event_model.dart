class Category {
  final int id;
  final String name;
  final String type;

  Category({required this.id, required this.name, required this.type});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      type: json['type'] ?? '',
    );
  }
}

class Photo {
  final int id;
  final String path;

  Photo({required this.id, required this.path});

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'] ?? 0,
      path: json['path'] ?? '',
    );
  }

 
  String get photoUrl => 'https://among-api.batukota.go.id/api/photos/$id';
}

class EventModel {
  final int id;
  final String title;
  final String date;
  final String address;
  final String ticket;
  final String description;
  final String map;
  final Category category;
  final List<Photo> photos;

  EventModel({
    required this.id,
    required this.title,
    required this.date,
    required this.address,
    required this.ticket,
    required this.description,
    required this.map,
    required this.category,
    required this.photos,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    var photosList = <Photo>[];
    if (json['photos'] != null) {
      photosList = List<Photo>.from(json['photos'].map((x) => Photo.fromJson(x)));
    }

    return EventModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      address: json['address'] ?? '',
      ticket: json['ticket'] ?? '',
      description: json['description'] ?? '',
      map: json['map'] ?? '',
      category: Category.fromJson(json['category'] ?? {}),
      photos: photosList,
    );
  }
}
