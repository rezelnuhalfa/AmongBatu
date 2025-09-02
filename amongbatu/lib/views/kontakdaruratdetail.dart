import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/emergencymodels.dart';

class KontakDaruratDetailPage extends StatelessWidget {
  final EmergencyContact contact;

  const KontakDaruratDetailPage({super.key, required this.contact});

  /// Fungsi membuka Google Maps (app atau web)
  void _openMap(String map) async {
    final parts = map.split(',');
    if (parts.length != 2) return;

    final lat = parts[0].trim();
    final lng = parts[1].trim();

    // URL untuk Google Maps app
    final Uri googleMapApp = Uri.parse("geo:$lat,$lng?q=$lat,$lng");
    // URL fallback web
    final Uri googleMapWeb =
        Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");

    try {
      await launchUrl(googleMapApp);
    } catch (e) {
      if (await canLaunchUrl(googleMapWeb)) {
        await launchUrl(googleMapWeb, mode: LaunchMode.externalApplication);
      } else {
        debugPrint("Tidak bisa membuka Google Maps");
      }
    }
  }

  /// Fungsi telepon
  void _makePhoneCall(String phone) async {
    final Uri phoneUri = Uri.parse("tel:$phone");
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      debugPrint("Tidak bisa melakukan panggilan ke $phone");
    }
  }

  /// AppBar custom
  Widget _customAppBar(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              contact.name,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// Build image kontak
  Widget _buildContactImage() {
    if (contact.photos.isNotEmpty && contact.photos[0].photoUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
        child: Image.network(
          contact.photos[0].photoUrl,
          width: double.infinity,
          height: 240,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _defaultImageLarge(),
        ),
      );
    }
    return _defaultImageLarge();
  }

  Widget _defaultImageLarge() {
    return Container(
      width: double.infinity,
      height: 240,
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: Icon(Icons.phone, size: 100, color: Colors.blue.shade700),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Column(
        children: [
          _customAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildContactImage(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contact.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            contact.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: Colors.black87,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const Divider(height: 24),

                          // Tombol telepon
                          InkWell(
                            onTap: () => _makePhoneCall(contact.phone),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.green.shade200,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.phone, color: Colors.green),
                                  const SizedBox(width: 8),
                                  Text(
                                    contact.phone,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Alamat
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: Colors.red.shade600,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  contact.address,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Tombol Google Maps
                          if (contact.map.isNotEmpty)
                            InkWell(
                              onTap: () => _openMap(contact.map),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.blue.shade200,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/GMAP.png',
                                      height: 28,
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      "Temukan di Google Maps",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Poppins',
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          if (contact.map.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            const Text(
                              "Tekan tombol di atas untuk melihat lokasi di Google Maps.",
                              style: TextStyle(
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ],
                      ),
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
