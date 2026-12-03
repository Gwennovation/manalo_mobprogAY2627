import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/app_user.dart';
import '../widgets/custom_text.dart';
import '../widgets/user_avatar.dart';

/// Enhancement 3: screen for the extra "Friends" tab.
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      itemCount: friends.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final friend = friends[index];
        return ListTile(
          leading: UserAvatar(
            userName: friend.name,
            imagePath: friend.avatarPath,
            radius: 24,
          ),
          title: CustomText(
            text: friend.name,
            fontSize: ScreenUtil().setSp(14),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          subtitle: CustomText(
            text: '${friend.mutualFriends} mutual friends',
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
          ),
          trailing: FilledButton.tonal(
            style: FilledButton.styleFrom(
              backgroundColor: GZ_TEXT_COLOR_WHITE,
              foregroundColor: GZ_DARK_PRIMARY,
            ),
            onPressed: () {},
            child: const Text('Message'),
          ),
        );
      },
    );
  }
}
