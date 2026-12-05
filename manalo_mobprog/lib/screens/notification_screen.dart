import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../providers/notification_provider.dart';
import '../utils/date_format.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds whenever a notification is marked as read.
    final provider = context.watch<NotificationProvider>();
    final notifications = provider.notifications;

    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: Column(
        children: [
          if (provider.unreadCount > 0)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: provider.markAllAsRead,
                child: const Text(
                  'Mark all as read',
                  style: TextStyle(color: GZ_PRIMARY),
                ),
              ),
            ),
          Expanded(
            // ListView.separated builds rows lazily as they scroll into view
            // and puts a Divider between them.
            child: ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final n = notifications[index];
                // Lab 3A: the renamed CustomInformation widget. The screen
                // turns each notification into plain text and a picture.
                return CustomInformation(
                  name: n.from.name,
                  message: n.type.message,
                  post: n.post == null ? null : 'Posted: ${n.post}',
                  description: n.description == null
                      ? null
                      : '"${n.description}"',
                  time: timeAgo(n.time),
                  imageUrl: n.from.avatarPath, // asset, network or empty
                  badgeIcon: n.type.icon,
                  badgeColor: n.type.color,
                  highlighted: !n.isRead,
                  showMenu: true,
                  onTap: () => provider.markAsRead(n),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
