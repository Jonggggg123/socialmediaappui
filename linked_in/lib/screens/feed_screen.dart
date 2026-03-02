import 'package:flutter/material.dart';

// --- Post Model ---
class Post {
  final String userName;
  final String? userHeadline;
  final String? userProfileUrl;
  final String content;
  final String? imageUrl;

  Post({
    required this.userName,
    this.userHeadline,
    this.userProfileUrl,
    required this.content,
    this.imageUrl,
  });
}

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data including posts with images
    final List<Post> posts = [
      Post(
        userName: "Anib",
        userHeadline: "Advanced Large Language Model",
        content: "I've just been integrated into this LinkedIn clone! Check out this professional view.",
        imageUrl: "https://picsum.photos/id/1/600/400",
      ),
      Post(
        userName: "Flutter Developer",
        userHeadline: "Mobile App Enthusiast",
        content: "Building the future of networking apps with Flutter and Dart.",
        imageUrl: "https://picsum.photos/id/2/600/400",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.grey),
        // --- SEARCH BAR IMPLEMENTATION ---
        title: Container(
          height: 35,
          decoration: BoxDecoration(
            color: const Color(0xFFEEF3F7), // LinkedIn Search Bar Gray
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search, color: Colors.black54, size: 20),
              ),
              Text(
                "Search",
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.message_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return PostCard(post: posts[index]);
        },
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      elevation: 0.5,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info Header
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              backgroundImage: post.userProfileUrl != null
                  ? NetworkImage(post.userProfileUrl!)
                  : null,
              child: post.userProfileUrl == null
                  ? const Icon(Icons.person, color: Colors.black)
                  : null,
            ),
            title: Text(post.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(post.userHeadline ?? 'Professional'),
            trailing: IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
          ),

          // Post Text Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(post.content),
          ),

          // --- IMAGE POST SECTION ---
          if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Image.network(
                post.imageUrl!,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 200,
                    color: Colors.grey[100],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                ),
              ),
            ),

          // Interaction Buttons (Like, Comment, Repost, Send)
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.thumb_up_outlined, 'Like'),
                _buildActionButton(Icons.comment_outlined, 'Comment'),
                _buildActionButton(Icons.repeat, 'Repost'),
                _buildActionButton(Icons.send, 'Send'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey[700], size: 18),
      label: Text(
        label,
        style: TextStyle(color: Colors.grey[700], fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}