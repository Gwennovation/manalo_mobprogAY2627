import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/app_user.dart';
import '../models/post.dart';
import '../widgets/custom_text.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/user_avatar.dart';

/// Enhancement 3: screen for the extra "Profile" tab. It reuses the same
/// post list and NewsFeedCard, filtered to the current user's posts.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myPosts = samplePosts.where((p) => p.author == currentUser).toList();

    return ListView(
      children: [
        Container(
          color: GZ_PRIMARY,
          padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(20)),
          child: Column(
            children: [
              CircleAvatar(
                radius: ScreenUtil().setSp(44),
                backgroundColor: Colors.white,
                child: UserAvatar(
                  userName: currentUser.name,
                  imagePath: currentUser.avatarPath,
                  radius: 40,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomText(
                text: currentUser.name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                text: 'INF 246 · Mobile Programming',
                fontSize: ScreenUtil().setSp(12),
                color: GZ_TEXT_COLOR_WHITE,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setSp(12),
            ScreenUtil().setSp(12),
            ScreenUtil().setSp(12),
            0,
          ),
          child: CustomText(
            text: 'My posts (${myPosts.length})',
            fontSize: ScreenUtil().setSp(15),
            color: GZ_DARK_PRIMARY,
            fontWeight: FontWeight.bold,
          ),
        ),
        for (final post in myPosts) NewsFeedCard.fromPost(post),
      ],
    );
  }
}
