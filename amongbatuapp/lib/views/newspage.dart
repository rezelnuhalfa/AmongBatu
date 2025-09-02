import 'package:flutter/material.dart';
import '../views/detailnewspage.dart';
import 'package:intl/intl.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final NewsService newsService = NewsService();
  List<NewsModel> allNews = [];
  List<NewsModel> displayedNews = [];

  bool isLoading = true;
  int currentPage = 1;
  int totalPages = 1;
  final int itemsPerPage = 15;

  @override
  void initState() {
    super.initState();
    fetchAllNews();
  }

  Future<void> fetchAllNews() async {
    setState(() => isLoading = true);
    try {
      allNews = await newsService.getAllNews();
      allNews = allNews.reversed.toList(); // ✅ berita terbaru di atas

      totalPages = (allNews.length / itemsPerPage).ceil();
      updateDisplayedNews();
    } catch (e) {
      debugPrint("Error fetch news: $e");
    }
    setState(() => isLoading = false);
  }

  void updateDisplayedNews() {
    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = startIndex + itemsPerPage;
    if (endIndex > allNews.length) endIndex = allNews.length;

    setState(() {
      displayedNews = allNews.sublist(startIndex, endIndex);
    });
  }

  String formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat("dd MMMM yyyy", "id_ID").format(date);
    } catch (_) {
      return dateStr;
    }
  }

  Widget buildCustomAppBar(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      height: topPadding + 60,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/BackgroundAtas.png"),
          fit: BoxFit.cover,
        ),
      ),
      padding: EdgeInsets.only(top: topPadding, left: 8, right: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          const Text(
            "Berita Kota Batu",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNewsCard(NewsModel news) {
    final String? photoUrl =
        (news.firstImageUrl != null && news.firstImageUrl!.isNotEmpty)
        ? news.firstImageUrl
        : null;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => NewsDetailPage(news: news)),
        );
      },
      child: Card(
        elevation: 5,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (photoUrl != null)
              Image.network(
                photoUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.grey,
                        size: 50,
                      ),
                    ),
                  );
                },
              ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatDate(news.date),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    news.description.replaceAll("\n", " ").length > 120
                        ? "${news.description.replaceAll("\n", " ").substring(0, 120)}..."
                        : news.description.replaceAll("\n", " "),
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Baca selengkapnya...",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPagination() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            color: currentPage > 1 ? Colors.blue : Colors.grey,
            onPressed: currentPage > 1
                ? () {
                    setState(() => currentPage--);
                    updateDisplayedNews();
                  }
                : null,
          ),
          Text(
            "Halaman $currentPage dari $totalPages",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 18),
            color: currentPage < totalPages ? Colors.blue : Colors.grey,
            onPressed: currentPage < totalPages
                ? () {
                    setState(() => currentPage++);
                    updateDisplayedNews();
                  }
                : null,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Column(
        children: [
          buildCustomAppBar(context),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : displayedNews.isEmpty
                ? const Center(
                    child: Text(
                      "Tidak ada berita tersedia",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        color: Colors.black87,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: displayedNews.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: buildNewsCard(displayedNews[index]),
                            );
                          },
                        ),
                      ),
                      buildPagination(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class MyName extends StatelessWidget {
  const MyName({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
