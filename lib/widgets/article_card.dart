import 'package:flutter/material.dart';
import '../models/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const ArticleCard({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dummyImage = "https://picsum.photos/200/300";

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ), // LinearGradient
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ), // BoxShadow
          ],
        ), // BoxDecoration
        child: Row(
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ), // BorderRadius.horizontal
              child: Image.network(
                article.image.isNotEmpty ? article.image : dummyImage,
                width: 110,
                height: 110,
                fit: BoxFit.cover,
              ), // Image.network
            ), // ClipRRect
            // TEXT
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TITLE
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ), // TextStyle
                    ), // Text
                    const SizedBox(height: 6),
                    // DESCRIPTION
                    Text(
                      article.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ), // TextStyle
                    ), // Text
                    const SizedBox(height: 6),
                    // SOURCE
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ), // EdgeInsets.symmetric
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ), // BoxDecoration
                      child: Text(
                        article.source.name,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.deepPurple,
                        ), // TextStyle
                      ), // Text
                    ), // Container
                  ],
                ), // Column
              ), // Padding
            ), // Expanded
          ],
        ), // Row
      ), // Container
    ); // GestureDetector
  }
}