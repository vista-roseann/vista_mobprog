import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.imageUrl,
    this.avatarAsset,
    this.avatarUrl,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? imageUrl;
  final String? avatarAsset;
  final String? avatarUrl;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});
  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(authorName: 'Roseann Mae Vista', date: 'November 30', text: '^_^', likes: 50,
      avatarAsset: 'assets/icons/pfp1.png', imageAsset: 'assets/images/logo.png'),
    Post(authorName: 'Bryannica Nepomuceno', date: 'November 29', text: 'A little progress each day adds up to big results.', likes: 200,
      avatarAsset: 'assets/icons/pfp2.jpg', imageAsset: 'assets/images/wallpaper.png'),
    Post(authorName: 'Katherine Reyes', date: 'November 28', text: 'Enjoying the little things today. ✨', likes: 87,
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=160'),
    Post(authorName: 'Miguel Santos', date: 'November 27', text: 'Good food, good mood!', likes: 34,
      imageUrl: 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=900'),
    Post(authorName: 'Andrea Cruz', date: 'November 26', text: 'Keep going. You are doing better than you think.', likes: 126),
    Post(authorName: 'Joshua Garcia', date: 'November 25', text: 'Weekend plans, anyone?', likes: 19,
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=160'),
    Post(authorName: 'Sofia Mendoza', date: 'November 24', text: 'A beautiful day to make new memories. 🌷', likes: 93,
      imageUrl: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900'),
    Post(authorName: 'Daniel Flores', date: 'November 23', text: 'Finally finished my task for today!', likes: 61),
    Post(authorName: 'Isabella Torres', date: 'November 22', text: 'Stay kind and spread positivity. 💛', likes: 145,
      avatarAsset: 'assets/icons/pfp2.jpg'),
    Post(authorName: 'Noah Castillo', date: 'November 21', text: 'Hello, everyone! Welcome to my page.', likes: 28),
  ];

  void _likePost(int index) => setState(() => _posts[index].likes++);

  @override
  Widget build(BuildContext context) => ListView.builder(
    padding: const EdgeInsets.only(top: 8),
    itemCount: _posts.length,
    itemBuilder: (context, index) {
      final post = _posts[index];
      return NewsFeedCard(
        authorName: post.authorName, date: post.date, text: post.text,
        likes: post.likes, imageAsset: post.imageAsset, imageUrl: post.imageUrl,
        avatarAsset: post.avatarAsset, avatarUrl: post.avatarUrl,
        onLike: () => _likePost(index),
      );
    },
  );
}
