import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import '../utils/date_format.dart';
import 'custom_text.dart';
import 'user_avatar.dart';

/// One row in the notification list. Named NotificationTile instead of
/// Notification because Flutter already has a Notification class in
/// material.dart; a different name means no `as notif` import is needed.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.notification, this.onTap});

  final AppNotification notification;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final n = notification;
    return Material(
      // Unread notifications get a mint background, like the real thing.
      color: n.isRead ? Colors.white : GZ_TEXT_COLOR_WHITE,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AvatarWithBadge(notification: n),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(13),
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(
                            text: n.from.name,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          TextSpan(text: ' ${n.type.message}'),
                        ],
                      ),
                    ),
                    // Optional lines only appear when the data has them.
                    if (n.post != null)
                      CustomText(
                        text: 'Posted: ${n.post}',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                    if (n.description != null)
                      CustomText(
                        text: '"${n.description}"',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.black87,
                        fontStyle: FontStyle.italic,
                      ),
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    CustomText(
                      text: timeAgo(n.time),
                      fontSize: ScreenUtil().setSp(11),
                      color: n.isRead ? Colors.grey : GZ_PRIMARY,
                      fontWeight: n.isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }
}

/// The user's avatar with a small colored icon showing the notification type.
class _AvatarWithBadge extends StatelessWidget {
  const _AvatarWithBadge({required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final type = notification.type;
    final badge = ScreenUtil().setSp(18);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        UserAvatar(
          userName: notification.from.name,
          imagePath: notification.from.avatarPath,
          radius: 25,
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: badge,
            height: badge,
            decoration: BoxDecoration(
              color: type.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Icon(type.icon, size: badge * 0.55, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
