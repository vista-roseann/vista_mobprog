import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String? imageAsset;
  final String? avatarAsset;
  final VoidCallback? onLike;

  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
    this.onLike,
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

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile picture and user information
          Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.lightGrey,
                backgroundImage: widget.avatarAsset != null
                    ? AssetImage(widget.avatarAsset!)
                    : null,
                child: widget.avatarAsset == null
                    ? const Icon(Icons.person, color: AppColors.grey)
                    : null,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.authorName,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 11.sp,
                      color: AppColors.grey,
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: AppColors.grey, size: 24.sp),
            ],
          ),

          SizedBox(height: 12.h),

          // Post text
          CustomText(text: widget.text, fontSize: 14.sp),

          // Post image (only displayed when an image is provided)
          if (widget.imageAsset != null) ...[
            SizedBox(height: 12.h),
            Image.asset(
              widget.imageAsset!,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 180.h,
                  color: AppColors.lightGrey,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: AppColors.grey,
                    size: 40,
                  ),
                );
              },
            ),
          ],

          SizedBox(height: 12.h),

          // Likes and comments count
          Row(
            children: [
              Icon(Icons.thumb_up, size: 15.sp, color: AppColors.facebookBlue),
              SizedBox(width: 5.w),
              CustomText(
                text: widget.likes.toString(),
                fontSize: 12.sp,
                color: AppColors.grey,
              ),
              const Spacer(),
              CustomText(
                text: '$_commentsCount comments',
                fontSize: 12.sp,
                color: AppColors.grey,
              ),
            ],
          ),

          Divider(height: 20.h, color: AppColors.lightGrey),

          // Like and Comment buttons
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  icon: Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  onTap: widget.onLike,
                ),
              ),
              Expanded(
                child: _ActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'Comment',
                  onTap: () {
                    _commentFocusNode.requestFocus();
                  },
                ),
              ),
              Expanded(
                child: _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // Write a comment field
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.lightGrey,
                child: Icon(Icons.person, color: AppColors.grey, size: 18),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: TextField(
                  controller: _commentController,
                  focusNode: _commentFocusNode,
                  decoration: InputDecoration(
                    hintText: 'Write a comment...',
                    filled: true,
                    fillColor: AppColors.background,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _addComment(),
                ),
              ),
              IconButton(
                onPressed: _addComment,
                icon: Icon(
                  Icons.send,
                  color: AppColors.facebookBlue,
                  size: 20.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Reusable action button widget
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _ActionButton({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18.sp, color: AppColors.grey),
      label: CustomText(text: label, fontSize: 12.sp, color: AppColors.grey),
    );
  }
}
