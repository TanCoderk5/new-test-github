import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<Map<String, dynamic>>> fetchPosts() async {
    try {
      final uri = Uri.parse('https://dummyjson.com/posts');
      final res = await http.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'FlutterApp/1.0',
        },
      );

      print('🔹 HTTP ${res.statusCode}');
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final posts = (body['posts'] as List).cast<Map<String, dynamic>>();
        return posts;
      } else {
        print('❌ Fetch failed — HTTP ${res.statusCode}');
        throw Exception('Failed to load (HTTP ${res.statusCode})');
      }
    } catch (e) {
      print('! Exception in ApiService.fetchPosts: $e');
      throw Exception('Failed to load data: $e');
    }
  }
}
