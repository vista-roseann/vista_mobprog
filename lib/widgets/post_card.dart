import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

/// Reusable newsfeed/profile post card.
/// Images can come from local assets or a network URL. Empty or invalid values
/// are handled with a simple placeholder instead of a broken image icon.
class NewsFeedCard extends StatefulWidget {
  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String? imageAsset;
  final String? imageUrl;
  final String? avatarAsset;
  final String? avatarUrl;
  final VoidCallback? onLike;
  final bool showCommentField;

  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.imageUrl,
    this.avatarAsset,
    this.avatarUrl,
    this.onLike,
    this.showCommentField = true,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  int _commentsCount = 42;

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _addComment() {
    if (_commentController.text.trim().isEmpty) return;
    setState(() {
      _commentsCount++;
      _commentController.clear();
    });
    _commentFocusNode.unfocus();
  }

  ImageProvider<Object>? _avatarProvider() {
    final asset = widget.avatarAsset?.trim() ?? '';
    final url = widget.avatarUrl?.trim() ?? '';
    if (asset.isNotEmpty) return AssetImage(asset);
    if (url.isNotEmpty) return NetworkImage(url);
    return null;
  }

  Widget _postImagePlaceholder() => Container(
    width: double.infinity,
    height: 180.h,
    color: AppColors.lightGrey,
    alignment: Alignment.center,
    child: const Icon(Icons.image_not_supported_outlined,
        color: AppColors.grey, size: 40),
  );

  Widget? _buildPostImage() {
    final asset = widget.imageAsset?.trim() ?? '';
    final url = widget.imageUrl?.trim() ?? '';
    if (asset.isEmpty && url.isEmpty) return null;
    final image = asset.isNotEmpty
        ? Image.asset(asset, width: double.infinity, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _postImagePlaceholder())
        : Image.network(url, width: double.infinity, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _postImagePlaceholder());
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: image,
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _avatarProvider();
    final postImage = _buildPostImage();
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.lightGrey,
              backgroundImage: avatar,
              onBackgroundImageError: avatar == null ? null : (_, __) {},
              child: avatar == null
                  ? const Icon(Icons.person, color: AppColors.grey)
                  : null,
            ),
            SizedBox(width: 10.w),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: widget.authorName, fontSize: 14.sp,
                    fontWeight: FontWeight.bold),
                CustomText(text: widget.date, fontSize: 11.sp,
                    color: AppColors.grey),
              ],
            )),
            Icon(Icons.more_horiz, color: AppColors.grey, size: 24.sp),
          ]),
          SizedBox(height: 12.h),
          CustomText(text: widget.text, fontSize: 14.sp),
          if (postImage != null) postImage,
          SizedBox(height: 12.h),
          Row(children: [
            Icon(Icons.thumb_up, size: 15.sp, color: AppColors.facebookBlue),
            SizedBox(width: 5.w),
            CustomText(text: widget.likes.toString(), fontSize: 12.sp,
                color: AppColors.grey),
            const Spacer(),
            CustomText(text: '$_commentsCount comments', fontSize: 12.sp,
                color: AppColors.grey),
          ]),
          Divider(height: 20.h, color: AppColors.lightGrey),
          Row(children: [
            Expanded(child: _ActionButton(
              icon: Icons.thumb_up_alt_outlined,
              label: 'Like', onTap: widget.onLike)),
            Expanded(child: _ActionButton(
              icon: Icons.chat_bubble_outline, label: 'Comment',
              onTap: widget.showCommentField
                  ? () => _commentFocusNode.requestFocus()
                  : null)),
            Expanded(child: _ActionButton(
              icon: Icons.share_outlined, label: 'Share', onTap: () {})),
          ]),
          if (widget.showCommentField) ...[
            SizedBox(height: 12.h),
            Row(children: [
              const CircleAvatar(radius: 16,
                backgroundColor: AppColors.lightGrey,
                child: Icon(Icons.person, color: AppColors.grey, size: 18)),
              SizedBox(width: 8.w),
              Expanded(child: TextField(
                controller: _commentController,
                focusNode: _commentFocusNode,
                decoration: InputDecoration(
                  hintText: 'Write a comment...', filled: true,
                  fillColor: AppColors.background,
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w, vertical: 8.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    borderSide: BorderSide.none),
                ),
                onSubmitted: (_) => _addComment(),
              )),
              IconButton(onPressed: _addComment,
                icon: Icon(Icons.send, color: AppColors.facebookBlue,
                    size: 20.sp)),
            ]),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _ActionButton({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) => TextButton.icon(
    onPressed: onTap,
    icon: Icon(icon, size: 18.sp, color: AppColors.grey),
    label: CustomText(text: label, fontSize: 12.sp, color: AppColors.grey),
  );
}
