import 'dart:convert';

class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    userId: json['userId'] ?? 0,
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    body: json['body'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': id,
    'title': title,
    'body': body,
  };

  static List<Post> listFromJson(String jsonString) {
    final data = json.decode(jsonString) as List;
    return data.map((e) => Post.fromJson(e)).toList();
  }

  static String listToJson(List<Post> posts) {
    final data = posts.map((p) => p.toJson()).toList();
    return json.encode(data);
  }
}
