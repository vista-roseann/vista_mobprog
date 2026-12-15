import 'package:flutter/material.dart';
import '../constants.dart';

/// Reusable notification information row with optional asset/network avatar.
class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.description,
    this.avatarAsset,
    this.avatarUrl,
  });

  final String name;
  final String description;
  final String? avatarAsset;
  final String? avatarUrl;

  ImageProvider<Object>? _avatarProvider() {
    final asset = avatarAsset?.trim() ?? '';
    final url = avatarUrl?.trim() ?? '';
    if (asset.isNotEmpty) return AssetImage(asset);
    if (url.isNotEmpty) return NetworkImage(url);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _avatarProvider();
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CircleAvatar(
            backgroundColor: AppColors.lightGrey,
            backgroundImage: avatar,
            onBackgroundImageError: avatar == null ? null : (_, __) {},
            child: avatar == null
                ? const Icon(Icons.person, color: AppColors.facebookBlue)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 3),
              const Text('Posted: Post', style: TextStyle(
                  color: AppColors.facebookBlue,
                  fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 5),
              Text(description, style: const TextStyle(
                  color: AppColors.black, fontSize: 14)),
            ],
          )),
        ]),
      ),
    );
  }
}
