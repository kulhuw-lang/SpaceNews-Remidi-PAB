import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Target REST API sesuai instruksi
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  static Future<List<dynamic>> fetchArticles() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        // Pada versi v4, datanya dibungkus di dalam array 'results'
        return data['results']; 
      } else {
        throw Exception('Gagal memuat berita dari server');
      }
    } catch (e) {
      throw Exception('Error Koneksi: $e');
    }
  }
}