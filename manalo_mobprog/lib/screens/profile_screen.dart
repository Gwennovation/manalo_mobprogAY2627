import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/app_user.dart';
import '../models/post.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import '../widgets/user_avatar.dart';

const String coverPhotoUrl = 'https://picsum.photos/id/1018/1000/500';

// Lab 3A, Enhancement 5: pictures for the Photos tab, assets and network.
const List<String> myPhotos = [
  'assets/images/post_waterfall.jpg',
  'https://picsum.photos/id/15/400/400',
  'https://picsum.photos/id/0/400/400',
  'assets/images/post_valley.jpg',
  'https://picsum.photos/id/28/400/400',
  'https://picsum.photos/id/1036/400/400',
  'https://picsum.photos/id/29/400/400',
  'https://picsum.photos/id/10/400/400',
  'https://picsum.photos/id/11/400/400',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    // The snippet puts the TabBarView in a SizedBox with height 2000. That
    // leaves a big empty space under short tabs and cuts off long ones, so
    // a NestedScrollView is used instead: the header scrolls away and each
    // tab scrolls as far as its own content.
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _header()),
          ],
          body: TabBarView(children: [_posts(), _about(), _photos()]),
        ),
      ),
    );
  }

  Widget _header() {
    final followers = currentUser.followers + (_isFollowing ? 1 : 0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            AppImage(
              coverPhotoUrl,
              height: ScreenUtil().setHeight(200),
              width: double.infinity,
              fallback: Container(color: GZ_LIGHT_PRIMARY),
            ),
            Positioned(
              bottom: -50,
              left: ScreenUtil().setWidth(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(54),
                    backgroundColor: Colors.white,
                    child: UserAvatar(
                      userName: currentUser.name,
                      imagePath: currentUser.avatarPath,
                      radius: 50,
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.grey[300],
                      child: const Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: ScreenUtil().setHeight(55)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Lab 3A, Enhancement 1: my name
              CustomText(
                text: currentUser.name,
                fontWeight: FontWeight.bold,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              // Lab 3A, Enhancement 2: followers and following
              Row(
                children: [
                  _count(followers),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  _label('followers'),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  Icon(
                    Icons.circle,
                    size: ScreenUtil().setSp(5),
                    color: Colors.grey,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  _count(currentUser.following),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  _label('following'),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Row(
                children: [
                  CustomButton(
                    buttonName: _isFollowing ? 'Following' : 'Follow',
                    fontColor: GZ_DARK_PRIMARY,
                    onPressed: () =>
                        setState(() => _isFollowing = !_isFollowing),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomButton(
                    buttonName: 'Message',
                    buttonType: 'outlined',
                    fontColor: GZ_DARK_PRIMARY,
                    outlineColor: GZ_PRIMARY,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ScreenUtil().setHeight(10)),
        TabBar(
          indicatorColor: GZ_PRIMARY,
          labelColor: GZ_PRIMARY,
          unselectedLabelColor: Colors.black,
          labelStyle: TextStyle(fontSize: ScreenUtil().setSp(15)),
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
      ],
    );
  }

  Widget _count(int value) => CustomText(
    text: compactCount(value),
    fontSize: ScreenUtil().setSp(15),
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  Widget _label(String text) => CustomText(
    text: text,
    fontSize: ScreenUtil().setSp(15),
    color: Colors.grey,
  );

  // Lab 3A, Enhancement 3: the same PostCard as the newsfeed, filtered to
  // my own posts.
  Widget _posts() {
    final myPosts = samplePosts.where((p) => p.author == currentUser).toList();
    return ListView.builder(
      // primary: true lets the list scroll together with the header
      primary: true,
      padding: EdgeInsets.zero,
      itemCount: myPosts.length,
      itemBuilder: (context, index) => PostCard.fromPost(myPosts[index]),
    );
  }

  // Lab 3A, Enhancement 4: About tab, reusing CustomInformation.
  Widget _about() {
    return ListView(
      primary: true,
      padding: EdgeInsets.zero,
      children: [
        const CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'College of Computing and Information Technologies',
          imageUrl: 'assets/images/nu_logo.png',
        ),
        CustomInformation(
          name: 'Section',
          post: 'INF 246',
          description: 'Mobile Programming, AY 2026–2027',
          icon: Icon(Icons.phone_android, size: ScreenUtil().setSp(26)),
        ),
        CustomInformation(
          name: 'Plays',
          post: 'Video games',
          description: 'Hence the gamepad profile picture',
          icon: Icon(Icons.sports_esports, size: ScreenUtil().setSp(26)),
        ),
        const CustomInformation(
          name: 'Likes',
          post: 'Hiking and nature trips',
          description: 'Waterfalls, rivers and tall trees',
          imageUrl: 'https://picsum.photos/id/1043/200/200',
        ),
        CustomInformation(
          name: 'Joined',
          post: 'Gwenzone',
          description: 'November 2026',
          icon: Icon(Icons.calendar_month, size: ScreenUtil().setSp(26)),
        ),
      ],
    );
  }

  // Lab 3A, Enhancement 5: Photos tab with GridView.count
  Widget _photos() {
    return GridView.count(
      primary: true,
      padding: EdgeInsets.all(ScreenUtil().setSp(8)),
      crossAxisSpacing: 4,
      mainAxisSpacing: 4,
      crossAxisCount: 3,
      children: [
        for (final photo in myPhotos)
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: AppImage(
              photo,
              fallback: Container(
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),
      ],
    );
  }
}

/// 1284 -> "1.2K", 312 -> "312", 1500000 -> "1.5M"
String compactCount(int n) {
  String short(double v) =>
      v.toStringAsFixed(v < 10 ? 1 : 0).replaceAll('.0', '');
  if (n >= 1000000) return '${short(n / 1000000)}M';
  if (n >= 1000) return '${short(n / 1000)}K';
  return '$n';
}
