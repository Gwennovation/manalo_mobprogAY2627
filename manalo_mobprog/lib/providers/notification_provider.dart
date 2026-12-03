import 'package:flutter/foundation.dart';

import '../models/app_notification.dart';
import '../models/app_user.dart';

/// Holds the notification list and its read/unread state. The bell badge in
/// the bottom bar and the notification screen both listen to it, so marking
/// one as read updates both at once.
class NotificationProvider extends ChangeNotifier {
  NotificationProvider() : _notifications = _buildSampleNotifications();

  final List<AppNotification> _notifications;

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAsRead(AppNotification notification) {
    if (notification.isRead) return;
    notification.isRead = true;
    notifyListeners();
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}

// General enhancement: 20 notifications. Times are relative to when the app
// starts, so "5m" / "3h" / "2d" always read naturally.
List<AppNotification> _buildSampleNotifications() {
  final now = DateTime.now();
  DateTime ago({int minutes = 0, int hours = 0, int days = 0}) =>
      now.subtract(Duration(minutes: minutes, hours: hours, days: days));

  const lab = 'Lab 2A done: list widgets...';
  const flutter = 'First Flutter app is running...';

  return [
    AppNotification(
      from: andrea,
      type: NotificationType.like,
      post: lab,
      time: ago(minutes: 2),
    ),
    AppNotification(
      from: miguel,
      type: NotificationType.comment,
      post: lab,
      description: 'Congrats! Ang ganda ng colors.',
      time: ago(minutes: 9),
    ),
    AppNotification(
      from: bea,
      type: NotificationType.friendRequest,
      time: ago(minutes: 25),
    ),
    AppNotification(
      from: paolo,
      type: NotificationType.share,
      post: lab,
      time: ago(minutes: 48),
    ),
    AppNotification(
      from: jasmine,
      type: NotificationType.like,
      post: lab,
      time: ago(hours: 1),
    ),
    AppNotification(
      from: carlo,
      type: NotificationType.mention,
      post: 'Org Christmas party',
      description: '@Gwyneth see you there!',
      time: ago(hours: 2),
    ),
    AppNotification(
      from: rafael,
      type: NotificationType.comment,
      post: lab,
      description: 'Pa-share naman ng notes haha',
      time: ago(hours: 3),
      isRead: true,
    ),
    AppNotification(
      from: lia,
      type: NotificationType.like,
      post: lab,
      time: ago(hours: 5),
      isRead: true,
    ),
    AppNotification(
      from: andrea,
      type: NotificationType.comment,
      post: lab,
      description: 'Can\'t wait to see the photo!',
      time: ago(hours: 8),
      isRead: true,
    ),
    AppNotification(
      from: miguel,
      type: NotificationType.like,
      post: flutter,
      time: ago(hours: 20),
      isRead: true,
    ),
    AppNotification(
      from: jasmine,
      type: NotificationType.friendRequest,
      time: ago(days: 1),
      isRead: true,
    ),
    AppNotification(
      from: paolo,
      type: NotificationType.comment,
      post: flutter,
      description: 'Nice one! Next stop, Android.',
      time: ago(days: 1, hours: 4),
      isRead: true,
    ),
    AppNotification(
      from: bea,
      type: NotificationType.like,
      post: flutter,
      time: ago(days: 2),
      isRead: true,
    ),
    AppNotification(
      from: carlo,
      type: NotificationType.share,
      post: flutter,
      time: ago(days: 3),
      isRead: true,
    ),
    AppNotification(
      from: lia,
      type: NotificationType.mention,
      post: 'Sunday market haul',
      description: '@Gwyneth you need these plants',
      time: ago(days: 4),
      isRead: true,
    ),
    AppNotification(
      from: rafael,
      type: NotificationType.like,
      post: flutter,
      time: ago(days: 5),
      isRead: true,
    ),
    AppNotification(
      from: andrea,
      type: NotificationType.share,
      post: flutter,
      time: ago(days: 6),
      isRead: true,
    ),
    AppNotification(
      from: miguel,
      type: NotificationType.friendRequest,
      time: ago(days: 8),
      isRead: true,
    ),
    AppNotification(
      from: jasmine,
      type: NotificationType.comment,
      post: flutter,
      description: 'Teach me pls',
      time: ago(days: 10),
      isRead: true,
    ),
    AppNotification(
      from: paolo,
      type: NotificationType.like,
      post: flutter,
      time: ago(days: 14),
      isRead: true,
    ),
  ];
}
