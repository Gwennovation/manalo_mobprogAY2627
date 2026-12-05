import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/app_user.dart';
import '../models/post.dart';
import '../utils/date_format.dart';
import 'app_image.dart';
import 'custom_text.dart';
import 'post_action_button.dart';
import 'user_avatar.dart';

/// Lab 3A: formerly NewsFeedCard (newsfeed_card.dart). Renamed to PostCard
/// because it is now used in two places: the newsfeed and the Posts tab of
/// the profile screen.
class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final String? imageUrl; // asset or network; null = no image
  final String? profileImageUrl; // asset or network; null/'' = initials

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.imageUrl,
    this.profileImageUrl,
    required this.date,
  });

  /// Builds a card straight from a Post, so the screens don't repeat the
  /// field-by-field mapping.
  PostCard.fromPost(Post post, {super.key})
    : userName = post.author.name,
      profileImageUrl = post.author.avatarPath,
      postContent = post.content,
      date = formatPostDate(post.date),
      numOfLikes = post.likes,
      numOfComments = post.comments,
      numOfShares = post.shares,
      imageUrl = post.imageUrl;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: avatar, name, date
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                UserAvatar(userName: userName, imagePath: profileImageUrl),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),

            // Post content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),

            // Only build the image area when the post has one
            if (imageUrl != null) _PostImage(imageUrl: imageUrl!),

            // Comment / share counts, only shown when there are any
            if (numOfComments > 0 || numOfShares > 0)
              Align(
                alignment: Alignment.centerRight,
                child: CustomText(
                  text: [
                    if (numOfComments > 0)
                      '$numOfComments comment${numOfComments == 1 ? '' : 's'}',
                    if (numOfShares > 0)
                      '$numOfShares share${numOfShares == 1 ? '' : 's'}',
                  ].join(' · '),
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.grey,
                ),
              ),

            // Lab 1A: widget-based action buttons
            Row(
              children: [
                LikeButton(initialLikes: numOfLikes),
                PostActionButton(
                  icon: Icons.mode_comment_outlined,
                  label: 'Comment',
                  onPressed: () {},
                ),
                PostActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
            const Divider(height: 1),
            SizedBox(height: ScreenUtil().setHeight(8)),

            // Write a comment
            Row(
              children: [
                UserAvatar(
                  userName: currentUser.name,
                  imagePath: currentUser.avatarPath,
                  radius: 15,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setSp(12),
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(30),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(15)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: GZ_DARK_PRIMARY,
            ),
          ],
        ),
      ),
    );
  }
}

/// Lab 3A, Enhancement 1: the post image can be an asset or a network
/// link. AppImage shows a Placeholder if the value is empty or the
/// picture fails to load.
class _PostImage extends StatelessWidget {
  const _PostImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(5)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: AppImage(
          imageUrl,
          height: ScreenUtil().setHeight(220),
          width: double.infinity,
        ),
      ),
    );
  }
}
