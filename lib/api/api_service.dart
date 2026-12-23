import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/news_article_model.dart';

class ApiService {
  static const String apiKey = '1eccd06fecb94665895784d537985a3a';
  static const String baseUrl = 'https://newsapi.org/v2/';

  /// Fetch sources for a category
  static Future<List<Map<String, String>>> getSources(String category) async {
    try {
      final categoryParam = category.toLowerCase();
      final url = Uri.parse('${baseUrl}top-headlines/sources?apiKey=$apiKey&category=$categoryParam');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final sourcesJson = data['sources'] as List<dynamic>? ?? [];
        final List<Map<String, String>> result = [];

        for (var s in sourcesJson) {
          result.add({
            'id': s['id']?.toString() ?? '',
            'name': s['name']?.toString() ?? 'News Source',
          });
        }
        return result;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching sources: $e');
      }
    }
    return [];
  }

  /// Fetch news articles by category or source
  static Future<List<NewsArticle>> getNewsArticles({
    required String category,
    String? sourceId,
  }) async {
    try {
      final categoryParam = category.toLowerCase();
      Uri url;
      if (sourceId != null && sourceId.isNotEmpty) {
        url = Uri.parse('${baseUrl}top-headlines?apiKey=$apiKey&sources=$sourceId');
      } else {
        url = Uri.parse('${baseUrl}top-headlines?apiKey=$apiKey&category=$categoryParam&language=en');
      }

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final articlesJson = data['articles'] as List<dynamic>? ?? [];

        return articlesJson
            .map((item) => NewsArticle.fromJson(item as Map<String, dynamic>))
            .where((article) => article.title.isNotEmpty && article.title != '[Removed]')
            .toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching news articles: $e');
      }
    }
    return [];
  }

  /// Search articles
  static Future<List<NewsArticle>> searchArticles(String query) async {
    try {
      final url = Uri.parse('${baseUrl}everything?apiKey=$apiKey&q=$query');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final articlesJson = data['articles'] as List<dynamic>? ?? [];

        return articlesJson
            .map((item) => NewsArticle.fromJson(item as Map<String, dynamic>))
            .where((article) => article.title.isNotEmpty && article.title != '[Removed]')
            .toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error searching articles: $e');
      }
    }
    return [];
  }
}
