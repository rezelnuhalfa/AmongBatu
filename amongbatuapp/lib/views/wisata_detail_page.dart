import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/tourism_model.dart';

class WisataDetailPage extends StatelessWidget {
  final Tourism wisata;

  const WisataDetailPage({super.key, required this.wisata});

  /// AppBar custom dengan background gambar full sampai status bar
  Widget _customAppBar(BuildContext context) {
    return SizedBox(
      height: 90, // lebih tinggi agar muat status bar + konten
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background gambar
          Image.asset(
            'assets/images/BackgroundAtas.png',
            fit: BoxFit.cover,
          ),

          // Konten dalam SafeArea biar aman dari notch
          SafeArea(
            bottom: false,
            child: Container(
              height: 70,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      wisata.name,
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
            ),
          ),
        ],
      ),
    );
  }

  /// Fungsi membuka Google Maps (app atau web fallback)
  Future<void> _openMap(String coordinate) async {
    if (coordinate.isEmpty) return;

    final parts = coordinate.split(',');
    if (parts.length != 2) return;

    final lat = parts[0].trim();
    final lng = parts[1].trim();

    final Uri googleMapApp = Uri.parse("geo:$lat,$lng?q=$lat,$lng");
    final Uri googleMapWeb =
        Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");

    try {
      if (await canLaunchUrl(googleMapApp)) {
        await launchUrl(googleMapApp);
      } else {
        await launchUrl(googleMapWeb, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint("Gagal membuka Google Maps: $e");
    }
  }

  /// Fungsi telepon
  Future<void> _makePhoneCall(String? phone) async {
    if (phone == null || phone.isEmpty) return;
    final Uri phoneUri = Uri.parse("tel:$phone");
    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        debugPrint("Tidak bisa melakukan panggilan ke $phone");
      }
    } catch (e) {
      debugPrint("Error saat mencoba panggilan: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final photoUrl =
        wisata.photos.isNotEmpty ? wisata.photos.first.fullUrl : null;

    return Scaffold(
      body: Column(
        children: [
          _customAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Foto wisata
                  if (photoUrl != null)
                    Image.network(
                      photoUrl,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 200,
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.broken_image,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nama wisata
                        Text(
                          wisata.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Alamat
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 22,
                              color: Colors.red,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                wisata.address,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Tombol telepon jika tersedia
                        if (wisata.phone != null && wisata.phone!.isNotEmpty)
                          GestureDetector(
                            onTap: () => _makePhoneCall(wisata.phone),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 14),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.green.shade200, width: 1),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.phone, color: Colors.green),
                                  const SizedBox(width: 8),
                                  Text(
                                    wisata.phone ?? "",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 12),

                        // Tombol Google Maps
                        if (wisata.map.isNotEmpty)
                          GestureDetector(
                            onTap: () => _openMap(wisata.map),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 14),
                              decoration: BoxDecoration(
                                color: Colors.teal.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.teal.shade200, width: 1),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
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
                        const SizedBox(height: 16),

                        // Deskripsi wisata
                        Text(
                          wisata.description.isNotEmpty
                              ? wisata.description
                              : "Tidak ada deskripsi.",
                          style: const TextStyle(fontSize: 16, height: 1.5),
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
    );
  }
}
