import 'user_model.dart';

class PostModel {
  final String id;
  final UserModel author;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  int likes;
  int comments;
  bool isLiked;

  PostModel({
    required this.id,
    required this.author,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
  });
}
