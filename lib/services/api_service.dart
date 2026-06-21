import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  static const String _baseUrl =
      "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        return results.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception(
          'Gagal memuat berita. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan pada jaringan: $e');
    }
  }
}
