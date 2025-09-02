import 'dart:async';
import 'dart:convert';
import 'package:among_batu/views/cctvpage.dart';
import 'package:flutter/material.dart';
import '../views/detailnewspage.dart';
import '../views/newspage.dart';
import '../views/produklokalpage.dart';
import '../views/kontakdaruratpage.dart';
import '../views/wisatapage.dart';
import '../views/pelayananpage.dart';
import '../models/news_model.dart';
import '../widgets/berita_card_skeleton.dart';
import '../widgets/info_icon_button.dart';
import '../views/events_page.dart';
import '../services/event_service.dart';
import '../models/event_model.dart';
import '../views/event_detail_page.dart';
import 'package:http/http.dart' as http;


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // News variables
  List<NewsModel> _newsList = [];
  bool _isLoadingNews = true;

  // Event variables
  List<EventModel> _eventList = [];
  bool _isLoadingEvents = true;

  final PageController _pageController = PageController(viewportFraction: 1);
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _fetchNews();
    _fetchEvents();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _autoScrollTimer?.cancel();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients && _newsList.isNotEmpty) {
        int nextPage = _pageController.page!.round() + 1;
        if (nextPage >= _newsList.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> _fetchNews() async {
    try {
      final response = await http.get(
        Uri.parse('https://among-api.batukota.go.id/api/news'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> newsData = data['data']?['data'] ?? [];

        setState(() {
          _newsList = newsData
              .map((item) => NewsModel.fromJson(item))
              .take(5)
              .toList();
          _isLoadingNews = false;
        });
      } else {
        debugPrint("Failed to load news, status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error fetching news: $e");
    }
  }

  Future<void> _fetchEvents() async {
    try {
      final events = await EventService.fetchEvents();
      setState(() {
        _eventList = events.take(5).toList();
        _isLoadingEvents = false;
      });
    } catch (e) {
      debugPrint("Error fetching events: $e");
      setState(() {
        _isLoadingEvents = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: DefaultTextStyle(
            style: const TextStyle(fontFamily: 'Poppins'),
            child: Column(
              children: [
                // ==== HEADER BERITA ====
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/BackgroundAtas.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/amongbatu.webp',
                                height: 48,
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'AMONG BATU',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Berita',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Berita Terhangat di Kota Batu',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // NEWS CAROUSEL
                          SizedBox(
                            height: 240,
                            child: _isLoadingNews
                                ? const BeritaCardSkeleton()
                                : PageView.builder(
                                    controller: _pageController,
                                    itemCount: _newsList.length,
                                    itemBuilder: (context, index) {
                                      final news = _newsList[index];
                                      final imageUrl = news.firstImageUrl;

                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  NewsDetailPage(news: news),
                                            ),
                                          );
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  imageUrl.isNotEmpty
                                                      ? Image.network(
                                                          imageUrl,
                                                          fit: BoxFit.cover,
                                                          errorBuilder:
                                                              (
                                                                context,
                                                                error,
                                                                stackTrace,
                                                              ) {
                                                                return Container(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade300,
                                                                  child: const Icon(
                                                                    Icons
                                                                        .broken_image,
                                                                    size: 60,
                                                                    color: Colors
                                                                        .grey,
                                                                  ),
                                                                );
                                                              },
                                                        )
                                                      : Container(
                                                          color: Colors
                                                              .grey
                                                              .shade300,
                                                          child: const Icon(
                                                            Icons
                                                                .image_not_supported,
                                                            size: 60,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          Colors.black
                                                              .withOpacity(0.6),
                                                          Colors.transparent,
                                                        ],
                                                        begin: Alignment
                                                            .bottomCenter,
                                                        end:
                                                            Alignment.topCenter,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 12,
                                                    left: 12,
                                                    right: 12,
                                                    child: Text(
                                                      news.title,
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                        height: 1.3,
                                                      ),
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),

                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const NewsPage(),
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              icon: const Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                              ),
                              label: const Text('Lihat Lebih'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ==== INFORMASI DAN PELAYANAN ====
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Informasi dan Pelayanan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 22, 116, 194),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Yuk lihat acara yang diselenggarakan di Kota Batu.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black, // default hitam
                        ),
                      ),
                      const SizedBox(height: 16),
                      Theme(
                        data: Theme.of(context).copyWith(
                          textTheme: const TextTheme(
                            bodyMedium: TextStyle(
                              color: Colors.black,
                            ), // default hitam
                          ),
                        ),
                        child: Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: [
                            InfoIconButton(
                              icon: Icons.place,
                              label: 'Wisata',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const WisataPage(),
                                  ),
                                );
                              },
                            ),
                            InfoIconButton(
                              icon: Icons.call,
                              label: 'Kontak Darurat',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const KontakDaruratPage(),
                                  ),
                                );
                              },
                            ),
                            InfoIconButton(
                              icon: Icons.shopping_cart,
                              label: 'Produk Lokal',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ProdukLokalPage(),
                                  ),
                                );
                              },
                            ),
                            InfoIconButton(
                              icon: Icons.videocam,
                              label: 'CCTV',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const CCTVPage(),
                                  ),
                                );
                              },
                            ),
                            InfoIconButton(
                              icon: Icons.miscellaneous_services_outlined,
                              label: 'Pelayanan',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ServicePage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ==== ACARA ====
                      const Text(
                        'Acara',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(
                            255,
                            22,
                            116,
                            194,
                          ), // default hitam
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Yuk lihat acara yang diselenggarakan di Kota Batu.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black, // default hitam
                        ),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        height: 200,
                        child: _isLoadingEvents
                            ? const Center(child: CircularProgressIndicator())
                            : _eventList.isEmpty
                            ? const Center(
                                child: Text(
                                  'Tidak ada acara',
                                  style: TextStyle(
                                    color: Colors.black,
                                  ), // default hitam
                                ),
                              )
                            : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: _eventList.length,
                                itemBuilder: (context, index) {
                                  final event = _eventList[index];
                                  final imageUrl = event.photos.isNotEmpty
                                      ? event.photos[0].photoUrl
                                      : '';

                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              EventDetailPage(event: event),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: 250,
                                      margin: const EdgeInsets.only(right: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.1,
                                            ),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(12),
                                                ),
                                            child: imageUrl.isNotEmpty
                                                ? Image.network(
                                                    imageUrl,
                                                    height: 120,
                                                    width: double.infinity,
                                                    fit: BoxFit.cover,
                                                  )
                                                : Container(
                                                    height: 120,
                                                    color: Colors.grey[300],
                                                    child: const Icon(
                                                      Icons.event,
                                                      size: 40,
                                                      color: Colors
                                                          .black, // default hitam
                                                    ),
                                                  ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  event.title,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .black, // default hitam
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  event.address,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors
                                                        .black, // default hitam
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),

                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EventsPage(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Color.fromARGB(255, 22, 116, 194),
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          icon: const Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: Color.fromARGB(255, 22, 116, 194),
                          ),
                          label: const Text('Lihat Lebih'),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
