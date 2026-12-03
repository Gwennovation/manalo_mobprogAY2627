import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../providers/notification_provider.dart';
import '../widgets/notification.dart';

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
                return NotificationTile(
                  notification: n,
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
