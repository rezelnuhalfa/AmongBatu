import 'package:flutter/material.dart';
import '../models/emergencymodels.dart';
import '../services/emergency_contact_service.dart.dart';
import '../views/kontakdaruratdetail.dart';

class KontakDaruratPage extends StatefulWidget {
  const KontakDaruratPage({super.key});

  @override
  State<KontakDaruratPage> createState() => _KontakDaruratPageState();
}

class _KontakDaruratPageState extends State<KontakDaruratPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late Future<List<EmergencyContact>> _futureContacts;

  final List<String> kategoriTab = [
    'Semua',
    'Bencana',
    'Keamanan',
    'Kesehatan',
    'Sarana dan Prasarana',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: kategoriTab.length, vsync: this);
    _futureContacts = EmergencyContactService.fetchContacts();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildContactCard(EmergencyContact contact) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => KontakDaruratDetailPage(contact: contact),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      splashColor: Colors.blue.shade100,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            contact.photos.isNotEmpty
                ? Container(
                    width: 80,
                    height: 80,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        contact.photos[0].photoUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultImage(),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey.shade200,
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : _defaultImage(),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    contact.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          contact.address,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.phone, size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 6),
                      Text(
                        contact.phone,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade800,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _defaultImage() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(Icons.phone, color: Colors.blue.shade700, size: 36),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: kategoriTab.length,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // AppBar + TabBar jadi satu
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/BackgroundAtas.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row AppBar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back,
                                color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Kontak Darurat",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // TabBar di atas gambar
                    TabBar(
                      controller: _tabController,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white70,
                      indicatorColor: Colors.white,
                      isScrollable: true,
                      indicatorWeight: 3,
                      tabs: kategoriTab
                          .map((e) => Tab(
                                child: Text(
                                  e,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
            // Konten TabBarView
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: FutureBuilder<List<EmergencyContact>>(
                  future: _futureContacts,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF1E90FF),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text(
                          'Data kontak darurat tidak tersedia',
                          style:
                              TextStyle(fontSize: 16, fontFamily: 'Poppins'),
                        ),
                      );
                    }

                    final allContacts = snapshot.data!;

                    return TabBarView(
                      controller: _tabController,
                      children: kategoriTab.map((kategori) {
                        if (kategori == 'Semua') {
                          return ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: allContacts.length,
                            itemBuilder: (context, index) =>
                                _buildContactCard(allContacts[index]),
                          );
                        } else {
                          final filtered = allContacts
                              .where((c) => c.category.name == kategori)
                              .toList();
                          return filtered.isEmpty
                              ? Center(
                                  child: Text(
                                    'Belum ada kontak  $kategori',
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 16,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: filtered.length,
                                  itemBuilder: (context, index) =>
                                      _buildContactCard(filtered[index]),
                                );
                        }
                      }).toList(),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
