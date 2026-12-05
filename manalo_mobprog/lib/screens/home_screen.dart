import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/app_user.dart';
import '../providers/notification_provider.dart';
import '../widgets/custom_text.dart';
import 'friends_screen.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

/// One tab: its screen, AppBar title and bottom-bar icon in one place.
/// Adding a tab means adding one entry to [_tabs].
class _Tab {
  const _Tab(this.title, this.icon, this.activeIcon, this.screen);

  final String title;
  final IconData icon;
  final IconData activeIcon;
  final Widget screen;
}

final List<_Tab> _tabs = [
  _Tab(APP_NAME, Icons.home_outlined, Icons.home, NewsFeedScreen()),
  _Tab('Friends', Icons.people_outline, Icons.people, FriendsScreen()),
  _Tab(
    'Notifications',
    Icons.notifications_outlined,
    Icons.notifications,
    NotificationScreen(),
  ),
  // Lab 3A, Enhancement 1: the Profile tab's AppBar shows my name.
  _Tab(currentUser.name, Icons.person_outline, Icons.person, ProfileScreen()),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHome = _selectedIndex == 0;
    final unread = context.watch<NotificationProvider>().unreadCount;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: GZ_TEXT_COLOR_WHITE,
        elevation: 2,
        centerTitle: false,
        // Lab 2A: the title follows the selected tab. Home shows the app
        // name as a logo; the other tabs show the page name.
        title: CustomText(
          text: _tabs[_selectedIndex].title,
          fontSize: ScreenUtil().setSp(isHome ? 25 : 22),
          color: isHome ? GZ_PRIMARY : GZ_DARK_PRIMARY,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.bold,
          letterSpacing: isHome ? -0.5 : 0,
        ),
        actions: [
          if (isHome) ...[
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.chat_bubble_outline),
            ),
          ],
        ],
      ),
      body: PageView(
        controller: _pageController,
        children: [for (final tab in _tabs) tab.screen],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      // Lab 2A: four items. With more than three, Flutter switches
      // to the "shifting" style, so the type is set to fixed.
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        selectedItemColor: GZ_PRIMARY,
        unselectedItemColor: Colors.grey.shade600,
        currentIndex: _selectedIndex,
        items: [
          for (final tab in _tabs)
            BottomNavigationBarItem(
              icon: _withBadge(tab, Icon(tab.icon), unread),
              activeIcon: _withBadge(tab, Icon(tab.activeIcon), unread),
              label: tab.title,
            ),
        ],
      ),
    );
  }

  /// Puts the unread count on the Notifications icon.
  Widget _withBadge(_Tab tab, Widget icon, int unread) {
    if (tab.title != 'Notifications') return icon;
    return Badge(
      isLabelVisible: unread > 0,
      label: Text('$unread'),
      backgroundColor: Colors.redAccent,
      child: icon,
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
