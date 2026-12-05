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
    this.imageUrl,
  });

  final AppUser author;
  final String content;
  final DateTime date;
  final int likes;
  final int comments;
  final int shares;
  // Lab 3A, Enhancement 1: an asset path or a network link.
  // null -> text-only post, '' or a broken link -> fallback (Placeholder)
  final String? imageUrl;
}

// Lab 2A: at least 10 posts (14 here), newest first.
final List<Post> samplePosts = [
  Post(
    author: currentUser,
    content:
        'Lab 3A done: my profile now has Posts, About and Photos tabs. '
        'This photo is loaded from the internet, not from assets.',
    date: DateTime(2026, 12, 5),
    likes: 67,
    comments: 9,
    shares: 2,
    imageUrl: 'https://picsum.photos/id/0/600/400',
  ),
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
    imageUrl: 'assets/images/post_fjord.jpg',
  ),
  Post(
    author: currentUser,
    content:
        'Lab 2A done: list widgets, a notification screen, and a new '
        'look for the app. Photo coming soon!',
    date: DateTime(2026, 12, 2),
    likes: 42,
    comments: 6,
    imageUrl: '', // empty on purpose -> shows the fallback
  ),
  Post(
    author: currentUser,
    content:
        'Chasing waterfalls before finals week hits. 10/10 would hike '
        'again.',
    date: DateTime(2026, 12, 1),
    likes: 173,
    comments: 21,
    shares: 5,
    imageUrl: 'assets/images/post_waterfall.jpg',
  ),
  Post(
    author: paolo,
    content: 'Study session fuel for finals week.',
    date: DateTime(2026, 12, 1),
    likes: 85,
    comments: 9,
    shares: 1,
    imageUrl: 'assets/images/post_coffee.jpg',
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
    content: 'Meet Bruno, the newest member of the family!',
    date: DateTime(2026, 11, 28),
    likes: 130,
    comments: 22,
    shares: 4,
    imageUrl: 'https://picsum.photos/id/237/600/400',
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
    author: currentUser,
    content:
        'Tip for anyone starting Flutter: split your app into screens/, '
        'widgets/ and models/ early. Future you will thank you.',
    date: DateTime(2026, 11, 24),
    likes: 38,
    comments: 11,
    shares: 6,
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
    author: currentUser,
    content: 'Weekend reset: tall trees, cold river, no Wi-Fi.',
    date: DateTime(2026, 11, 15),
    likes: 120,
    comments: 14,
    shares: 3,
    imageUrl: 'assets/images/post_valley.jpg',
  ),
  Post(
    author: lia,
    content: 'Sunday market haul: fresh mangoes and too many plants.',
    date: DateTime(2025, 12, 14),
    likes: 91,
    comments: 5,
    shares: 2,
    imageUrl: '', // no photo uploaded -> fallback
  ),
];
