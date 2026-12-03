const _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// "December 2" for this year, "December 14, 2025" for older posts.
String formatPostDate(DateTime date, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final label = '${_months[date.month - 1]} ${date.day}';
  return date.year == today.year ? label : '$label, ${date.year}';
}

/// Short relative time for notifications: "now", "5m", "3h", "2d", "1w".
String timeAgo(DateTime time, {DateTime? now}) {
  final diff = (now ?? DateTime.now()).difference(time);
  if (diff.inMinutes < 1) return 'now';
  if (diff.inHours < 1) return '${diff.inMinutes}m';
  if (diff.inDays < 1) return '${diff.inHours}h';
  if (diff.inDays < 7) return '${diff.inDays}d';
  return '${diff.inDays ~/ 7}w';
}
