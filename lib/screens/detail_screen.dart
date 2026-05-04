import 'package:flutter/material.dart';
import '../models/article.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  DetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(article.title, style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text(article.description),
            SizedBox(height: 10),
            Text("Source: ${article.source.name}"),
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}