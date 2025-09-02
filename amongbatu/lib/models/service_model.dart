class ServiceModel {
  final int id;
  final String name;
  final String link;
  final List<ServicePhoto> photos;

  ServiceModel({
    required this.id,
    required this.name,
    required this.link,
    required this.photos,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      photos: (json['photos'] is List)
          ? (json['photos'] as List)
              .map((p) => ServicePhoto.fromJson(p))
              .toList()
          : [],
    );
  }
}

class ServicePhoto {
  final int id;

  ServicePhoto({required this.id});

  factory ServicePhoto.fromJson(Map<String, dynamic> json) {
    return ServicePhoto(id: json['id'] ?? 0);
  }

  String get photoUrl =>
      "https://among-api.batukota.go.id/api/photos/$id";
}
