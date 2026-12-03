import 'app_user.dart';

/// Enhancement 1: one post's data. The newsfeed builds a card from each
/// Post, so adding a post means adding one entry to [samplePosts].
class Post {
  const Post({
    required this.author,
    required this.content,
    required this.date,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.hasImage = false,
    this.imagePath,
  });

  final AppUser author;
  final String content;
  final DateTime date;
  final int likes;
  final int comments;
  final int shares;
  final bool hasImage; // true + no imagePath -> Placeholder
  final String? imagePath;
}

// General enhancement: 10 posts, newest first.
final List<Post> samplePosts = [
  Post(
    author: andrea,
    content: 'Kamusta! Last week of classes before the break, let\'s go.',
    date: DateTime(2026, 12, 3),
    likes: 100,
    comments: 14,
    shares: 2,
  ),
  Post(
    author: miguel,
    content: 'Finally saw the fjords in person. Worth every hour of travel.',
    date: DateTime(2026, 12, 2),
    likes: 248,
    comments: 37,
    shares: 11,
    hasImage: true,
    imagePath: 'assets/images/post_fjord.jpg',
  ),
  Post(
    author: currentUser,
    content:
        'Lab 2A done: list widgets, a notification screen, and a new '
        'look for the app. Photo coming soon!',
    date: DateTime(2026, 12, 2),
    likes: 42,
    comments: 6,
    hasImage: true, // no imagePath on purpose -> shows the Placeholder
  ),
  Post(
    author: paolo,
    content: 'Study session fuel for finals week.',
    date: DateTime(2026, 12, 1),
    likes: 85,
    comments: 9,
    shares: 1,
    hasImage: true,
    imagePath: 'assets/images/post_coffee.jpg',
  ),
  Post(
    author: bea,
    content:
        'Anyone have notes for Data Structures? I missed Tuesday\'s '
        'lecture.',
    date: DateTime(2026, 11, 30),
    likes: 7,
    comments: 15,
  ),
  Post(
    author: carlo,
    content: 'Kicking off the holiday season with the org Christmas party!',
    date: DateTime(2026, 11, 28),
    likes: 130,
    comments: 22,
    shares: 4,
    hasImage: true,
  ),
  Post(
    author: jasmine,
    content:
        'Tried making sinigang from scratch for the first time. '
        'Lola approved.',
    date: DateTime(2026, 11, 25),
    likes: 64,
    comments: 12,
  ),
  Post(
    author: rafael,
    content: 'Basketball at the covered court, 5 PM. Need two more players.',
    date: DateTime(2026, 11, 22),
    likes: 18,
    comments: 27,
  ),
  Post(
    author: currentUser,
    content: 'First Flutter app is running in Chrome. Small steps!',
    date: DateTime(2026, 11, 21),
    likes: 56,
    comments: 8,
    shares: 1,
  ),
  Post(
    author: lia,
    content: 'Sunday market haul: fresh mangoes and too many plants.',
    date: DateTime(2025, 12, 14),
    likes: 91,
    comments: 5,
    shares: 2,
    hasImage: true,
  ),
];
