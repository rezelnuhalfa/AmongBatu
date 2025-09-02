class NewsModel {
  final int id;
  final String title;
  final String description;
  final String date;
  final String source;

  NewsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.source,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {                                                  
    return NewsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: json['date'] ?? '',
      source: json['source'] ?? '',
    );
  }

  /// ✅ URL foto pertama berdasarkan id berita
  String get firstImageUrl {
    return "https://among-api.batukota.go.id/api/photos/$id";
  }
}
   