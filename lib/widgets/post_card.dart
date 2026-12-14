import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final String? imageUrl; // asset path, network URL, or empty (= no image)
  final String? profileImageUrl; // asset path, network URL, or empty

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.imageUrl,
    this.profileImageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final likeColor = _liked ? AppColors.facebookBlue : AppColors.greyText;
    final hasImage =
        widget.imageUrl != null && widget.imageUrl!.trim().isNotEmpty;

    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar + name + date
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              children: [
                AppImage(
                  path: widget.profileImageUrl,
                  width: 40.w,
                  height: 40.w,
                  circular: true,
                  fallbackIcon: Icons.person,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: widget.date,
                        fontSize: 12.sp,
                        color: AppColors.greyText,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
          ),

          // Post text
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: CustomText(text: widget.postContent, fontSize: 15.sp),
          ),
          SizedBox(height: 10.h),

          // Post image: only when the post has one
          if (hasImage)
            AppImage(
              path: widget.imageUrl,
              width: double.infinity,
              height: 200.h,
            ),

          // Counts
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: '${widget.numOfLikes + (_liked ? 1 : 0)} likes',
                  fontSize: 12.sp,
                  color: AppColors.greyText,
                ),
                Expanded(
                  child: CustomText(
                    text:
                        '${widget.numOfComments} comments  •  ${widget.numOfShares} shares',
                    fontSize: 12.sp,
                    color: AppColors.greyText,
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Like / Comment / Share
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: () => setState(() => _liked = !_liked),
                icon: Icon(
                  _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  color: likeColor,
                  size: 20.sp,
                ),
                label: CustomText(
                  text: 'Like',
                  fontSize: 13.sp,
                  color: likeColor,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.comment_outlined,
                    color: AppColors.greyText, size: 20.sp),
                label: CustomText(
                  text: 'Comment',
                  fontSize: 13.sp,
                  color: AppColors.greyText,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.share_outlined,
                    color: AppColors.greyText, size: 20.sp),
                label: CustomText(
                  text: 'Share',
                  fontSize: 13.sp,
                  color: AppColors.greyText,
                ),
              ),
            ],
          ),

          // "Write a comment..."
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 12.h),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: CustomText(
                text: 'Write a comment...',
                fontSize: 13.sp,
                color: AppColors.greyText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}