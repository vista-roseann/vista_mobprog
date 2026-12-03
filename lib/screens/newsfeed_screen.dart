<<<<<<< HEAD
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

/// A single newsfeed post. Each post has its own content and optional image.
=======

import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
<<<<<<< HEAD
  // Part B: ten posts with different values. Images are optional.
  final List<Post> _posts = [
    Post(authorName: 'Roseann Vista', date: 'November 30', text: '^_^', likes: 50,
      avatarAsset: 'assets/icons/pfp1.png', imageAsset: 'assets/images/logo.png'),
    Post(authorName: 'Bryannica Nepomuceno', date: 'November 29', text: 'A little progress each day adds up to big results.', likes: 200,
      avatarAsset: 'assets/icons/pfp2.jpg', imageAsset: 'assets/images/wallpaper.png'),
    Post(authorName: 'Katherine Reyes', date: 'November 28', text: 'Enjoying the little things today. ✨', likes: 87),
    Post(authorName: 'Miguel Santos', date: 'November 27', text: 'Good food, good mood!', likes: 34,),
    Post(authorName: 'Andrea Cruz', date: 'November 26', text: 'Keep going. You are doing better than you think.', likes: 126,),
    Post(authorName: 'Joshua Garcia', date: 'November 25', text: 'Weekend plans, anyone?', likes: 19,),
    Post(authorName: 'Sofia Mendoza', date: 'November 24', text: 'A beautiful day to make new memories. 🌷', likes: 93,),
    Post(authorName: 'Daniel Flores', date: 'November 23', text: 'Finally finished my task for today!', likes: 61,),
    Post(authorName: 'Isabella Torres', date: 'November 22', text: 'Stay kind and spread positivity. 💛', likes: 145,),
    Post(authorName: 'Noah Castillo', date: 'November 21', text: 'Hello, everyone! Welcome to my page.', likes: 28,),
  ];

  void _likePost(int index) {
    setState(() => _posts[index].likes += 1);
=======
  final List<Post> _posts = [
    Post(
      authorName: 'Roseann Vista',
      date: 'October 22',
      text: '^_^',
      likes: 50,
      avatarAsset: 'assets/icons/pfp1.png',
      imageAsset: 'assets/images/#conan.jpg',
    ),
    Post(
      authorName: 'Bryannica Nepomuceno',
      date: 'December 28',
      text: 'AMAZING!!!',
      likes: 200,
      avatarAsset: 'assets/icons/pfp2.jpg',
      imageAsset: 'assets/images/wallpaper.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
<<<<<<< HEAD
=======

>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
