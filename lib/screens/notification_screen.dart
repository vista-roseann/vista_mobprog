import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class AppNotification {
  const AppNotification({required this.name, required this.description});

  final String name;
  final String description;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Part B: notifications are stored as data and displayed with ListView.builder.
  static const List<AppNotification> _notifications = [
    AppNotification(name: 'Roseann Vista', description: 'liked your recent post.'),
    AppNotification(name: 'Bryannica Nepomuceno', description: 'commented on your photo.'),
    AppNotification(name: 'Katherine Reyes', description: 'liked your post.'),
    AppNotification(name: 'Miguel Santos', description: 'mentioned you in a comment.'),
    AppNotification(name: 'Andrea Cruz', description: 'shared your post.'),
    AppNotification(name: 'Joshua Garcia', description: 'liked your recent photo.'),
    AppNotification(name: 'Sofia Mendoza', description: 'commented: Looking great!'),
    AppNotification(name: 'Daniel Flores', description: 'started following your updates.'),
    AppNotification(name: 'Isabella Torres', description: 'liked your post.'),
    AppNotification(name: 'Noah Castillo', description: 'mentioned you in a post.'),
    AppNotification(name: 'Roseann Vista', description: 'commented: Keep it up!'),
    AppNotification(name: 'Bryannica Nepomuceno', description: 'reacted to your photo.'),
    AppNotification(name: 'Katherine Reyes', description: 'shared your recent post.'),
    AppNotification(name: 'Miguel Santos', description: 'liked your comment.'),
    AppNotification(name: 'Andrea Cruz', description: 'commented on your post.'),
    AppNotification(name: 'Joshua Garcia', description: 'reacted to your update.'),
    AppNotification(name: 'Sofia Mendoza', description: 'liked your recent post.'),
    AppNotification(name: 'Daniel Flores', description: 'mentioned you in a comment.'),
    AppNotification(name: 'Isabella Torres', description: 'commented: Amazing!'),
    AppNotification(name: 'Noah Castillo', description: 'liked your photo.'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return NotificationWidget(
          name: notification.name,
          description: notification.description,
        );
      },
    );
  }
}
