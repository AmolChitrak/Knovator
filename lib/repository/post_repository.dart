import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/post.dart';

class PostRepository {
  static const baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client httpClient;

  PostRepository({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  Future<List<Post>> fetchPosts() async {
    final url = Uri.parse('$baseUrl/posts');
    final resp = await httpClient.get(
      url,
      headers: {
        'User-Agent': 'FlutterApp',
        'Accept': 'application/json'
      },
    ).timeout(const Duration(seconds: 15));

    if (resp.statusCode == 200) {
      final List<dynamic> body = json.decode(resp.body);
      return body.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load posts (status ${resp.statusCode})');
    }
  }


  Future<Post> fetchPostById(int id) async {
    final url = Uri.parse('$baseUrl/posts/$id');
    final resp = await httpClient.get(url).timeout(const Duration(seconds: 15));
    if (resp.statusCode == 200) {
      final Map<String, dynamic> body = json.decode(resp.body);
      return Post.fromJson(body);
    } else {
      throw Exception('Failed to load post (status ${resp.statusCode})');
    }
  }
}
