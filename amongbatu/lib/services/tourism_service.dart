import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/tourism_model.dart';

class TourismService {
  final String baseUrl = "https://among-api.batukota.go.id/api/tourisms";

  Future<List<Tourism>> fetchTourisms() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> tourismList = data['data']['data'];
      return tourismList.map((json) => Tourism.fromJson(json)).toList();
    } else {
      throw Exception("Gagal mengambil data wisata: ${response.statusCode}");
    }
  }
}
