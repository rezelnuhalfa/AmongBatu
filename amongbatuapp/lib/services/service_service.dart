import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_model.dart';

class ServiceService {
  static const String baseUrl =
      "https://among-api.batukota.go.id/api/services?with=photos";

  Future<List<ServiceModel>> fetchServices() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body);
      final dataObj = jsonBody['data'];
      if (dataObj is Map<String, dynamic>) {
        final list = dataObj['data'];
        if (list is List) {
          return list.map((e) => ServiceModel.fromJson(e)).toList();
        }
      }
      throw Exception("Format data API tidak sesuai");
    } else {
      throw Exception("Gagal memuat layanan (${response.statusCode})");
    }
  }
}
