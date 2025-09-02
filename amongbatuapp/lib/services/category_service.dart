import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';

class CategoryService {
  static const _baseUrl = 'https://among-api.batukota.go.id/api/categories';

  Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse(_baseUrl));

    if (res.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(res.body);
      final data = jsonData['data'] ?? {};
      final List<dynamic> list = data['data'] ?? [];

      return list.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories, status code: ${res.statusCode}');
    }
  }
}
