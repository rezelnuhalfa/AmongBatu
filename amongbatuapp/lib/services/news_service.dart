import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  final String baseUrl = "https://among-api.batukota.go.id/api";

  Future<List<NewsModel>> getAllNews() async {
    List<NewsModel> allNews = [];
    int page = 1;
    bool hasNextPage = true;

    while (hasNextPage) {
      final url = Uri.parse('$baseUrl/news?withphotos&page=$page');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        final List<dynamic> newsListJson = jsonData['data']?['data'] ?? [];

        if (newsListJson.isEmpty) break;

        allNews.addAll(
          newsListJson.map((json) => NewsModel.fromJson(json)).toList(),
        );

        int lastPage = jsonData['data']?['last_page'] ?? page;
        if (page >= lastPage) {
          hasNextPage = false;
        } else {
          page++;
        }
      } else {
        throw Exception("Gagal memuat berita (Status ${response.statusCode})");
      }
    }

    return allNews;
  }
}
