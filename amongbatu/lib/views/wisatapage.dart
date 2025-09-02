// wisata_page.dart
import 'package:flutter/material.dart';
import '../models/tourism_model.dart';
import '../services/tourism_service.dart';
import 'wisata_detail_page.dart';

class WisataPage extends StatefulWidget {
  const WisataPage({super.key});

  @override
  State<WisataPage> createState() => _WisataPageState();
}

class _WisataPageState extends State<WisataPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TourismService _tourismService = TourismService();

  Map<String, List<Tourism>> wisataByKategori = {};
  bool isLoading = true;
  String errorMsg = '';

  @override
  void initState() {
    super.initState();
    _loadWisata();
  }

  Future<void> _loadWisata() async {
    try {
      final tourisms = await _tourismService.fetchTourisms();

      final destinasi = tourisms
          .where((t) => t.category.type == "Destinasi Wisata")
          .toList();

      final Map<String, List<Tourism>> grouped = {};
      for (var t in destinasi) {
        grouped.putIfAbsent(t.category.name, () => []);
        grouped[t.category.name]!.add(t);
      }

      wisataByKategori = grouped;
      _tabController =
          TabController(length: wisataByKategori.keys.length, vsync: this);

      setState(() {
        isLoading = false;
        errorMsg = '';
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMsg = 'Error saat mengambil data: $e';
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _customAppBar() {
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
          const Text(
            "Wisata",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return Scaffold(
      body: Column(
        children: [
          _customAppBar(),
          const Expanded(
            child: Center(
              child: CircularProgressIndicator(color: Colors.teal),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return _buildLoading();

    if (errorMsg.isNotEmpty) {
      return Scaffold(
        body: Column(
          children: [
            _customAppBar(),
            Expanded(
              child: Center(
                child: Text(
                  errorMsg,
                  style: const TextStyle(fontSize: 16, color: Colors.redAccent),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (wisataByKategori.isEmpty) {
      return Scaffold(
        body: Column(
          children: [
            _customAppBar(),
            const Expanded(
              child: Center(child: Text('Wisata tidak ditemukan')),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _customAppBar(),
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorWeight: 4,
                indicatorColor: Colors.teal.shade700,
                labelColor: Colors.teal.shade700,
                unselectedLabelColor: Colors.grey.shade600,
                tabs: wisataByKategori.keys
                    .map((kategori) => Tab(
                          child: Text(
                            kategori,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: wisataByKategori.entries.map((entry) {
                  final wisataList = entry.value;
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: wisataList.length,
                    itemBuilder: (context, index) {
                      final wisata = wisataList[index];
                      final photoUrl = wisata.photos.isNotEmpty
                          ? "https://among-api.batukota.go.id/api/photos/${wisata.photos.first.id}"
                          : null;

                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WisataDetailPage(wisata: wisata),
                            ),
                          );
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 4,
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (photoUrl != null)
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12)),
                                  child: Image.network(
                                    photoUrl,
                                    height: 180,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Container(
                                      height: 180,
                                      width: double.infinity,
                                      color: Colors.grey.shade200,
                                      child: const Icon(
                                        Icons.broken_image,
                                        size: 50,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      wisata.name,
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      wisata.address,
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.grey),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      wisata.description,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
