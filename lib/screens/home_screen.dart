import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/article.dart';
import 'detail_screen.dart';
import '../widgets/article_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Article>> futureArticles;

  @override
  void initState() {
    super.initState();
    futureArticles = ApiService.fetchArticles();
  }

  // Refresh data
  Future<void> _refreshData() async {
    setState(() {
      futureArticles = ApiService.fetchArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "News Today",
          style: TextStyle(fontWeight: FontWeight.bold),
        ), // Text
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ), // AppBar
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ), // LinearGradient
        ), // BoxDecoration
        child: RefreshIndicator(
          onRefresh: _refreshData,
          child: FutureBuilder<List<Article>>(
            future: futureArticles,
            builder: (context, snapshot) {
              // Loading state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } 
              // Error state
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    "Terjadi kesalahan:\n${snapshot.error}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ), // Text
                ); // Center
              }
              // Empty data state
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text(
                    "Data tidak tersedia",
                    style: TextStyle(fontSize: 16),
                  ), // Text
                ); // Center
              }

              final articles = snapshot.data!;

              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: articles.length + 1,
                itemBuilder: (context, index) {
                  // Header section
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.deepPurple, Colors.purpleAccent],
                          ), // LinearGradient
                          borderRadius: BorderRadius.circular(16),
                        ), // BoxDecoration
                        child: const Row(
                          children: [
                            Icon(
                              Icons.newspaper,
                              color: Colors.white,
                              size: 40,
                            ), // Icon
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Berita Terbaru Hari Ini",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ), // TextStyle
                              ), // Text
                            ), // Expanded
                          ],
                        ), // Row
                      ), // Container
                    ); // Padding
                  }

                  final article = articles[index - 1];

                  return ArticleCard(
                    article: article,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(article: article),
                        ), // MaterialPageRoute
                      );
                    },
                  ); // ArticleCard
                },
              ); // ListView.builder
            },
          ), // FutureBuilder
        ), // RefreshIndicator
      ), // Container
    ); // Scaffold
  }
}