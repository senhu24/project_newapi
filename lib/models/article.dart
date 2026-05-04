import 'source.dart';

class Article {
  final String title;
  final String description;
  final String image;
  final Source source;

  Article({
    required this.title,
    required this.description,
    required this.image,
    required this.source,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      image: json['urlToImage'] ?? '',
      source: Source.fromJson(json['source'] ?? {}),
    ); // Article
  }
}