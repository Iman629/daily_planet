import 'dart:convert';
import 'package:daily_planet/models/article_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static final _apiKey = dotenv.env['NEWS_API_KEY'] ?? '';
  static const _baseUrl = 'https://newsapi.org/v2/top-headlines';
  static const _country = 'us';

  static Future<List<Article>> fetchTopHeadlines() async {
    final url = Uri.parse('$_baseUrl?country=$_country&apiKey=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final articlesJson = jsonData['articles'] as List;
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch news');
    }
  }
}
