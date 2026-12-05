/// A user of the app. Posts, notifications and the friends list all point
/// to these, so a name or photo only has to be written once.
class AppUser {
  const AppUser({
    required this.name,
    this.avatarPath,
    this.mutualFriends = 0,
    this.followers = 0,
    this.following = 0,
  });

  final String name;
  final String? avatarPath; // asset or network link; null/'' -> initials
  final int mutualFriends;
  final int followers; // Lab 3A, Enhancement 2
  final int following;
}

const AppUser currentUser = AppUser(
  name: 'Gwyneth Manalo',
  avatarPath: 'assets/images/avatar_gwyneth.png',
  followers: 1284,
  following: 312,
);

const AppUser andrea = AppUser(
  name: 'Andrea Santos',
  avatarPath: 'assets/images/avatar_andrea.jpg',
  mutualFriends: 24,
);
const AppUser miguel = AppUser(
  name: 'Miguel Reyes',
  avatarPath: 'assets/images/avatar_miguel.jpg',
  mutualFriends: 12,
);
const AppUser paolo = AppUser(
  name: 'Paolo Cruz',
  avatarPath: 'assets/images/avatar_paolo.jpg',
  mutualFriends: 31,
);
// Lab 3A, Enhancement 1: a mix of network photos, an empty value and a
// broken link, to check that every case still shows something.
const AppUser bea = AppUser(name: 'Bea Villanueva', mutualFriends: 8);
const AppUser carlo = AppUser(
  name: 'Carlo Mendoza',
  avatarPath:
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
  mutualFriends: 5,
);
const AppUser jasmine = AppUser(
  name: 'Jasmine Tan',
  avatarPath: 'https://picsum.photos/id/1025/200/200',
  mutualFriends: 17,
);
const AppUser rafael = AppUser(
  name: 'Rafael Domingo',
  avatarPath: '', // empty -> initials
  mutualFriends: 3,
);
const AppUser lia = AppUser(
  name: 'Lia Fernandez',
  avatarPath: 'https://picsum.photos/id/0/notfound', // broken -> initials
  mutualFriends: 9,
);

const List<AppUser> friends = [
  andrea,
  miguel,
  paolo,
  bea,
  carlo,
  jasmine,
  rafael,
  lia,
];
