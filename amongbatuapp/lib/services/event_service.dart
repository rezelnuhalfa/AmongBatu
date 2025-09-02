import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/event_model.dart';

class EventService {
  static const String baseUrl = 'https://among-api.batukota.go.id/api/events';

  static Future<List<EventModel>> fetchEvents() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData['data'] != null && jsonData['data']['data'] != null) {
        return List<EventModel>.from(
          jsonData['data']['data'].map((x) => EventModel.fromJson(x)),
        );
      } else {
        return [];
      }
    } else {
      throw Exception('Gagal memuat data event');
    }
  }
}
