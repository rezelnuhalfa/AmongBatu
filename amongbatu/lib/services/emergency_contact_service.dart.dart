import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/emergencymodels.dart';

class EmergencyContactService {
  static const String baseUrl =
      'https://among-api.batukota.go.id/api/emergency_contacts';

  static Future<List<EmergencyContact>> fetchContacts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        // Ambil array dari pagination
        final List<dynamic> dataList =
            jsonData['data']?['data'] as List<dynamic>? ?? [];

        return dataList
            .map((e) => EmergencyContact.fromJson(e))
            .toList();
      } else {
        throw Exception('Gagal memuat kontak darurat. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Gagal memuat data: $e');
    }
  }
}
