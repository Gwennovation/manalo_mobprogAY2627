/// A user of the app. Posts, notifications and the friends list all point
/// to these, so a name or photo only has to be written once.
class AppUser {
  const AppUser({required this.name, this.avatarPath, this.mutualFriends = 0});

  final String name;
  final String? avatarPath; // null -> UserAvatar shows initials
  final int mutualFriends;
}

const AppUser currentUser = AppUser(
  name: 'Gwyneth Manalo',
  avatarPath: 'assets/images/avatar_gwyneth.jpg',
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
const AppUser bea = AppUser(name: 'Bea Villanueva', mutualFriends: 8);
const AppUser carlo = AppUser(name: 'Carlo Mendoza', mutualFriends: 5);
const AppUser jasmine = AppUser(name: 'Jasmine Tan', mutualFriends: 17);
const AppUser rafael = AppUser(name: 'Rafael Domingo', mutualFriends: 3);
const AppUser lia = AppUser(name: 'Lia Fernandez', mutualFriends: 9);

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
