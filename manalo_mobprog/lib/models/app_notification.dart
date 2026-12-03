import 'package:flutter/material.dart';

import '../constants.dart';
import 'app_user.dart';

/// What happened. Each type has its own icon, color and wording, so the
/// notification widget doesn't need an if/else for every case.
enum NotificationType {
  like(Icons.thumb_up, GZ_PRIMARY, 'liked your post'),
  comment(Icons.mode_comment, GZ_SECONDARY, 'commented on your post'),
  share(Icons.share, Color(0xFF52B788), 'shared your post'),
  friendRequest(Icons.person_add, GZ_DARK_PRIMARY, 'sent you a friend request'),
  mention(
    Icons.alternate_email,
    Color(0xFF74C69D),
    'mentioned you in a comment',
  );

  const NotificationType(this.icon, this.color, this.message);

  final IconData icon;
  final Color color;
  final String message;
}

class AppNotification {
  AppNotification({
    required this.from,
    required this.type,
    required this.time,
    this.post,
    this.description,
    this.isRead = false,
  });

  final AppUser from;
  final NotificationType type;
  final DateTime time;
  final String? post; // the post it refers to (none for friend requests)
  final String? description; // e.g. the comment text
  bool isRead;
}
