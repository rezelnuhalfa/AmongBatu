import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event_model.dart';
import 'package:url_launcher/url_launcher.dart';

class EventDetailPage extends StatelessWidget {
  final EventModel event;

  const EventDetailPage({super.key, required this.event});

  String formatDate(String date) {
    try {
      final parsedDate = DateTime.parse(date);
      return DateFormat('dd MMM yyyy, HH:mm').format(parsedDate);
    } catch (_) {
      return date;
    }
  }

  void _openMap(String map) async {
    final parts = map.split(',');
    if (parts.length == 2) {
      final lat = parts[0].trim();
      final lng = parts[1].trim();
      final Uri url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
      );
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    }
  }

  Widget _customAppBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top, // untuk notch
        left: 16,
        right: 16,
      ),
      height: MediaQuery.of(context).padding.top + 70,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/BackgroundAtas.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              event.title,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventImage() {
    if (event.photos.isNotEmpty && event.photos[0].path.isNotEmpty) {
      return Image.network(
        event.photos[0].photoUrl,
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 220,
            color: Colors.grey[300],
            child: const Icon(Icons.event, size: 80, color: Colors.white),
          );
        },
      );
    } else {
      return Container(
        height: 220,
        color: Colors.grey[300],
        child: const Icon(Icons.event, size: 80, color: Colors.white),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        bottom: true, // lindungi bawah
        top: false, // biar appbar full sampai notch
        child: Column(
          children: [
            _customAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildEventImage(),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(event.title,
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(formatDate(event.date),
                                  style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(event.address,
                                    style:
                                        const TextStyle(color: Colors.grey)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text("Kategori: ${event.category.name}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                              )),
                          const Divider(height: 24),
                          const Text("Deskripsi",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(event.description,
                              style: const TextStyle(
                                  fontSize: 14, height: 1.5)),
                          const SizedBox(height: 16),
                          if (event.map.isNotEmpty)
                            GestureDetector(
                              onTap: () => _openMap(event.map),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 14),
                                decoration: BoxDecoration(
                                  color: Colors.teal.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: Colors.teal.shade200, width: 1),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/GMAP.png',
                                      width: 28,
                                      height: 28,
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      "Temukan di Google Maps",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.teal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
