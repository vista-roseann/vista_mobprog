import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class AppNotification {
  const AppNotification({required this.name, required this.description,
    this.avatarAsset, this.avatarUrl});
  final String name;
  final String description;
  final String? avatarAsset;
  final String? avatarUrl;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<AppNotification> _notifications = [
    AppNotification(name: 'Bryannica Nepomuceno', description: 'liked your recent post.', avatarAsset: 'assets/icons/pfp2.jpg'),
    AppNotification(name: 'Katherine Reyes', description: 'commented on your photo.', avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=160'),
    AppNotification(name: 'Miguel Santos', description: 'liked your post.'),
    AppNotification(name: 'Andrea Cruz', description: 'mentioned you in a comment.'),
    AppNotification(name: 'Joshua Garcia', description: 'shared your post.', avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=160'),
    AppNotification(name: 'Sofia Mendoza', description: 'liked your recent photo.'),
    AppNotification(name: 'Daniel Flores', description: 'commented: Looking great!'),
    AppNotification(name: 'Isabella Torres', description: 'started following your updates.', avatarAsset: 'assets/icons/pfp2.jpg'),
    AppNotification(name: 'Noah Castillo', description: 'liked your post.'),
    AppNotification(name: 'Roseann Mae Vista', description: 'shared your recent post.', avatarAsset: 'assets/icons/pfp1.png'),
    AppNotification(name: 'Bryannica Nepomuceno', description: 'reacted to your photo.', avatarAsset: 'assets/icons/pfp2.jpg'),
    AppNotification(name: 'Katherine Reyes', description: 'commented: Keep it up!', avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=160'),
    AppNotification(name: 'Miguel Santos', description: 'liked your comment.'),
    AppNotification(name: 'Andrea Cruz', description: 'commented on your post.'),
    AppNotification(name: 'Joshua Garcia', description: 'reacted to your update.'),
    AppNotification(name: 'Sofia Mendoza', description: 'liked your recent post.'),
    AppNotification(name: 'Daniel Flores', description: 'mentioned you in a comment.'),
    AppNotification(name: 'Isabella Torres', description: 'commented: Amazing!'),
    AppNotification(name: 'Noah Castillo', description: 'liked your photo.'),
    AppNotification(name: 'Roseann Mae Vista', description: 'received a new reaction.', avatarAsset: 'assets/icons/pfp1.png'),
  ];

  @override
  Widget build(BuildContext context) => ListView.builder(
    padding: const EdgeInsets.symmetric(vertical: 8),
    itemCount: _notifications.length,
    itemBuilder: (context, index) {
      final item = _notifications[index];
      return NotificationWidget(name: item.name,
        description: item.description,
        avatarAsset: item.avatarAsset, avatarUrl: item.avatarUrl);
    },
  );
}
