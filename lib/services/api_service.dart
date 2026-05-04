import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';
import '../models/source.dart';

class ApiService {
  static const String url = "https://dummyjson.com/posts";

  static Future<List<Article>> fetchArticles() async {
    final res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      final data = json.decode(res.body);

      List list = data['posts'];

      return list
          .map(
            (e) => Article(
              title: e['title'],
              description: e['body'],
              image: '',
              source: Source(name: "Dummy API"),
            ), // Article
          )
          .toList();
    } else {
      throw Exception("Gagal load data");
    }
  }
}