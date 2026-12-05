# manalo_mobprogAY2627

Mobile Programming laboratory activities, AY 2026–2027.
Gwyneth S. Manalo — INF 246

| Folder | Description |
|---|---|
| `manalo_mobprog/` | Flutter application. Lab 1A code is on the `lab_act1` branch, Lab 2A (Gwenzone) is on `lab_act2`, and Lab 3A (profile screen) is on `lab_act3`. |
| `Manalo_LabAct2A.pdf` / `.docx` | Lab 2A submission form (PDF to submit, Word version to edit) |
| `Manalo_LabAct3A.pdf` / `.docx` | Lab 3A submission form |

## Lab Activity 0A: Flutter Installation and Project Setup

### Discussion

**Setup and challenges.** Flutter was already installed on my MacBook (Flutter 3.47.9, stable channel, in `~/flutter`), so I mostly had to check that the toolchain was configured correctly. Git was already installed too. The main challenge was that my machine was only partly set up for mobile development. The Flutter SDK worked, but the platform tools for Android and iOS were missing.

**Errors from `flutter doctor`.** Running `flutter doctor` reported issues in two categories:

- **Android toolchain ✗** – "Unable to locate Android SDK." Android Studio and the Android SDK are not installed, so I can't build for an Android emulator or phone yet.
- **Xcode !** – "Xcode installation is incomplete," and CocoaPods is not installed. This blocks iOS and macOS builds.
- Chrome, connected devices, and network resources all passed. I also noticed the VS Code `code` command was not on my PATH, and Flutter showed a notice that a newer version is available.

**How I resolved them.** The lab allows Chrome for testing when the Android tools aren't configured yet, so I chose **Chrome (web)** as my target device. I created the project with the Empty Application template (`flutter create --empty manalo_mobprog`), checked that it compiled with `flutter build web`, and ran it with `flutter run -d chrome`. It showed the "Hello World!" screen. To develop for Android later, I need to install Android Studio, let it download the SDK, run `flutter doctor --android-licenses`, and create an emulator. For iOS, I need the full Xcode from the App Store, `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`, and CocoaPods.

**What I learned.** Flutter is more than one SDK. It depends on a separate toolchain for each target platform, and `flutter doctor` is the quickest way to see which targets are ready. A ✗ in one category doesn't stop you from working, as long as at least one target (here, Chrome) is ready. Reading the full doctor output, which links to a fix for each issue, is faster than guessing.

**Practices for the future.**
- Run `flutter doctor` before each new project, and after any OS or Flutter update.
- Install Android Studio and set up an emulator early, before a lab that needs one.
- Keep Flutter on the stable channel and update it regularly (`flutter upgrade`).
- Keep the SDK in a fixed location that's on my PATH, and add the `code` command to my shell PATH.
- Commit to Git often, and keep build output out of the repo with `.gitignore`.

## Lab Activity 1A: File Structuring | Design Pattern

### Discussion

**How the image is added to `newsfeed_card.dart`.** I added an optional `String? imagePath` field next to the existing `bool hasImage` field in `NewsFeedCard`. In the card's `Column`, the image area uses a collection-if: `if (hasImage) _PostImage(imagePath: imagePath)`. This builds the image only when the post has one. A text-only post has no empty `SizedBox` or blank space where the image would go.

**Making it dynamic.** `_PostImage` is a small private widget in the same file. It decides what to show:
- If `imagePath` is given, it shows `Image.asset(imagePath!)` with `fit: BoxFit.cover` and `width: double.infinity`, so any image fills the card width and gets cropped to the same height. `ClipRRect` rounds the corners.
- If `hasImage` is true but no path is given, it shows Flutter's `Placeholder()` widget (Enhancement 1).
- `errorBuilder` also falls back to the `Placeholder`, so a wrong file name shows a placeholder instead of the red error box.

The images live in `assets/images/`, and that folder is listed under `flutter: assets:` in `pubspec.yaml`. Without that entry, `Image.asset` can't find the file at runtime. `newsfeed_screen.dart` now has four posts that cover all three cases: a text-only post, two posts with an image, and a post with `hasImage: true` but no file. The avatars and post photos are free stock photos from Unsplash, credited in `assets/images/CREDITS.md`.

**Avatar (Enhancement 2).** I made a `UserAvatar` widget (`widgets/user_avatar.dart`) that wraps `CircleAvatar`. It shows the user's photo through `foregroundImage: AssetImage(...)` when an `avatarPath` is passed. Otherwise it shows the user's initials, which works the same way as the optional post image.

**Widget-based buttons (Enhancement 3).** The three `TextButton.icon` blocks were nearly identical, so I moved them into one reusable `PostActionButton` widget (icon, label, onPressed, isActive). `LikeButton` is a `StatefulWidget` built on top of it. Tapping it toggles the liked state, switches between the outlined and filled thumbs-up icons, and adds 1 to the like count.

**Fixes to the given snippet.** The imports in `main.dart` started with `/` (`'/screens/home_screen.dart'`), which doesn't resolve, so I changed them to relative paths. The screens imported `custom_font.dart` and used `CustomFont`, but the file in the folder structure is `custom_text.dart` with class `CustomText`, so I used `CustomText` everywhere. I skipped the Klavika and Frutiger font files because they are optional and licensed, so Flutter falls back to its default font.

**What I learned.** Splitting the app into `screens/`, `widgets/`, and `constants.dart` makes each file small and easy to find. A change to the card only touches `newsfeed_card.dart`. Making fields nullable (`String?`) and checking them in `build()` lets one widget handle posts with or without an image or photo, instead of needing separate widgets.

## Lab Activity 2: List Widgets

### Running the app

```
cd manalo_mobprog
flutter pub get
flutter run -d chrome
```

### What changed

| File | Change |
|---|---|
| `lib/widgets/notification.dart` | New. `NotificationTile`: one notification row (avatar with a type badge, message, post, comment text, time) |
| `lib/screens/notification_screen.dart` | New. The 20 notifications in a `ListView.separated`, with "Mark all as read" |
| `lib/screens/friends_screen.dart`, `profile_screen.dart` | New. Screens for the two extra bottom-bar tabs |
| `lib/models/` | New. `Post`, `AppNotification` (+ `NotificationType`) and `AppUser` data classes, with the 13 sample posts |
| `lib/providers/notification_provider.dart` | New. Read/unread state for notifications, using the `provider` package |
| `lib/utils/date_format.dart` | New. Post dates ("December 2") and notification times ("5m", "3h") |
| `lib/screens/home_screen.dart` | Four tabs, a title that follows the tab, an unread badge on the bell |
| `lib/screens/newsfeed_screen.dart` | Posts built with `ListView.builder` from the post list |
| `lib/widgets/newsfeed_card.dart` | `NewsFeedCard.fromPost()`, comment and share counts |
| `lib/constants.dart`, `main.dart`, `web/`, `android/`, `ios/` | New app name (Gwenzone) and forest green & mint palette |

### Discussion

**Doing the posts efficiently.** In Lab 1A every post was a `NewsFeedCard` written out by hand in `newsfeed_screen.dart`. Writing 10 or more that way would mean a long, repetitive file. Instead I made a `Post` class (`models/post.dart`) that holds one post's data: author, text, date, likes, comments, shares, and whether it has an image. All 13 posts (the lab asks for at least 10) live in one list, `samplePosts`. The newsfeed is now a `ListView.builder` that turns each `Post` into a card with `NewsFeedCard.fromPost(post)`. Adding a 14th post is one more entry in the list, and the screen code doesn't change. `ListView.builder` also only builds the cards that are on screen, so a long feed stays fast. Authors are `AppUser` objects (`models/app_user.dart`), so a name and photo are written once and reused by posts, notifications and the friends list.

**Doing the notifications efficiently.** The 20 notifications use the same idea. Each one is an `AppNotification` with who it's from, a type, a time, and an optional post and comment. The type is an enum, `NotificationType` (like, comment, share, friend request, mention), and each value stores its own icon, color and message. So `NotificationTile` just reads `type.icon` and `type.message` instead of using an if/else for each kind. The screen shows them with `ListView.separated`, which draws a `Divider` between rows. Optional lines like "Posted: ..." and the comment text use a collection-if, so a friend request has no empty lines.

I used the `provider` package (listed in the materials) for read/unread state. `NotificationProvider` holds the list and an `unreadCount`. Tapping a notification marks it as read, and `notifyListeners()` updates both the notification screen (the mint background goes away) and the red badge on the bell icon. Both widgets listen to the same provider, so I didn't have to pass callbacks between screens.

**Enhancement 1: dynamic posts.**
- *Number of values:* each `Post` has its own `likes`, `comments` and `shares`. The like count shows on the Like button, and the card shows "14 comments · 2 shares" only when there are any.
- *Date in every post:* dates are stored as `DateTime`, not text. `formatPostDate()` turns them into "December 2", and adds the year for older posts ("December 14, 2025").
- *Placeholder or none:* `hasImage` and `imagePath` cover three cases: no image (text only), an image file, and `hasImage: true` with no file, which shows Flutter's `Placeholder`. The feed has posts of all three kinds.

**Enhancement 2: dynamic AppBar title.** The four tabs are a list of `_Tab` objects in `home_screen.dart`, each with its title, icons and screen. The AppBar shows `_tabs[_selectedIndex].title`, so it changes when you tap a tab or swipe between pages. The Home tab shows the app name as a green logo with search and chat icons. The other tabs show the page name ("Friends", "Notifications", "Profile").

**Enhancement 3: more BottomNavigationBarItems.** The bar now has Home, Friends, Notifications and Profile. The items are built from the same `_tabs` list, so the icons, titles and pages can't get out of order. The bell has a `Badge` with the unread count. Friends lists the users with their mutual friends. Profile shows my gamer avatar (an original gamepad drawing, not a photo of a person) and reuses `NewsFeedCard` to show only my own 5 posts, filtered from the same `samplePosts` list. Because `currentUser` has an `avatarPath`, my avatar also appears next to every "Write a comment..." box without changing the card code.

**Enhancement 4: app name.** The app is now **Gwenzone**. The name is a constant in `constants.dart` (`APP_NAME`, `APP_TITLE`), used for the AppBar logo and the `MaterialApp` title. I also changed the name in `web/index.html` and `web/manifest.json` (the browser tab), the Android label and the iOS display name, so the installed app shows Gwenzone too.

**Enhancement 5: color palette.** I picked a forest green & mint palette and replaced the `FB_` colors in `constants.dart` with `GZ_` ones: `GZ_PRIMARY` forest green `#2D6A4F`, `GZ_SECONDARY` leaf green `#40916C`, `GZ_DARK_PRIMARY` deep pine `#1B4332`, `GZ_LIGHT_PRIMARY` mint `#95D5B2` and `GZ_TEXT_COLOR_WHITE` mint cream `#D8F3DC`. I also set `ColorScheme.fromSeed(seedColor: GZ_PRIMARY)` in the theme, so Flutter's own widgets (buttons, ripples, the selected tab) use the green too.

**Challenges and how I solved them.**
- *Class name clash.* The snippet names the widget `Notification`, but Flutter's `material.dart` already has a `Notification` class. That's why the snippet needs `import ... as notif`. I named mine `NotificationTile` instead, so it can be imported normally.
- *Overflow with 20 notifications.* The snippet puts the notifications in a `Column`. A `Column` doesn't scroll, so 20 rows would run off the screen and show the yellow-and-black overflow stripes. Using `ListView.separated` makes the list scroll.
- *Bottom bar with four items.* With more than three items, `BottomNavigationBar` switches to the "shifting" style by default, where the unselected icons become white and seem to disappear on a white bar. Setting `type: BottomNavigationBarType.fixed` keeps all four icons visible.
- *Long text in a row.* The snippet uses a `Spacer` between the text and the `...` icon. With a long message ("Carlo Mendoza mentioned you in a comment") the text has no width limit and can overflow. Wrapping the text column in `Expanded` instead gives it the remaining width, so long messages wrap to the next line.
- *Snippet fixes from Lab 1A.* As before, the snippet imports `custom_font.dart` and uses `CustomFont`, so I used my `CustomText` widget.
- *Times that make sense.* Fixed notification times would read as "3w ago" a few weeks after the lab. The sample times are set relative to when the app starts, so they always read as "2m", "3h", "2d" and so on.

**What I learned.** Separating the *data* (models and lists) from the *widgets* that display it is what made 13 posts and 20 notifications easy: the widgets are written once and the lists can grow. `ListView.builder` and `ListView.separated` are the right tools for long, scrollable lists. Provider is a simple way to share state, like unread notifications, between parts of the app that are far apart in the widget tree.

## Lab Activity 3: Layout Widgets

### What changed

| File | Change |
|---|---|
| `lib/screens/profile_screen.dart` | Rebuilt: cover photo, avatar, name, followers/following, Follow and Message buttons, and Posts / About / Photos tabs |
| `lib/widgets/custom_button.dart` | New. One button widget for elevated, outlined and text buttons |
| `lib/widgets/post_card.dart` | Renamed from `newsfeed_card.dart` (`NewsFeedCard` → `PostCard`). Images can be assets or network links |
| `lib/widgets/custom_info.dart` | Renamed from `notification.dart` (`NotificationTile` → `CustomInformation`). Takes plain values, so it is used for notifications and the About tab |
| `lib/widgets/app_image.dart` | New. Loads an asset or a network image, with a fallback when the value is empty or the picture fails to load |
| `lib/widgets/user_avatar.dart`, `lib/models/` | Avatars can be network links; followers and following on `AppUser`; posts use `imageUrl` |
| `lib/screens/home_screen.dart`, `notification_screen.dart`, `newsfeed_screen.dart` | Profile tab title shows my name; screens use the renamed widgets |

### Discussion

The main part of this lab was reusing the widgets I already had on a new screen. I renamed newsfeed_card.dart to post_card.dart (class PostCard) because the card is now used in two places, the newsfeed and the Posts tab of the profile. The Posts tab just takes my own posts from the samplePosts list and makes a PostCard for each one with PostCard.fromPost, the same way the newsfeed does, so I didn't have to write a new card for the wall posts. I also renamed notification.dart to custom_info.dart (class CustomInformation). Before, the widget needed an AppNotification, so it could only show notifications. I changed it to take simple values instead: a name, a message, a post, a description, a time, and an image or an icon. Now the notification screen turns each notification into those values, and the About tab gives it its own values like "Studies at" and "National University". The new CustomButton widget handles elevated, outlined and text buttons in one widget, and I used it for the Follow and Message buttons.

For Enhancement 1, the AppBar on the Profile tab and the name on the profile both show my name. They come from currentUser, so the name is only written once. To handle both asset and network images, I made an AppImage widget in widgets/app_image.dart. If the value starts with http it uses Image.network, otherwise it uses Image.asset. If the value is empty or the picture can't load, it shows a fallback instead. For posts, no image means a text-only post, and an empty value shows a Placeholder. UserAvatar uses the same check and shows the person's initials as the fallback. To test it, the newsfeed has posts with network images, asset images and empty values, and the notifications have users with asset photos, network photos, an empty value, and a broken link.

For Enhancement 2, I added followers and following to AppUser. I have 1284 followers and 312 following, and a small compactCount function shows 1284 as "1.3K". Tapping Follow changes the button to Following and adds one to the follower count.

For Enhancement 3, the Posts tab reuses PostCard like I explained above, so my posts look the same as in the newsfeed.

For Enhancement 4, the About tab has five CustomInformation rows: where I study (with the NU logo as an asset image), my section, video games, hiking (with a network image), and when I joined Gwenzone.

For Enhancement 5, the Photos tab uses GridView.count with 3 columns and 9 photos. Some are assets and some are network images, and they all go through AppImage, so a photo that doesn't load shows a grey box with an icon.

I ran into a few problems along the way. The snippet puts the TabBarView inside a SizedBox with a height of 2000, so the About tab had a big empty space under it and the posts could get cut off. I used a NestedScrollView instead, so the header scrolls away and each tab is only as long as its content. After that, the lists in the tabs didn't scroll together with the header in Chrome, so I had to set primary: true on the ListView and GridView. The snippet's GridView has primary: false, which breaks this. The snippet's CustomButton also changes its own fields inside build() and needs "ignore: must_be_immutable", so I made it a StatelessWidget with final fields. When I renamed the files, the imports in the newsfeed and notification screens broke, and flutter analyze helped me find all of them. I also couldn't use currentUser.name in my tabs list because it was const, so I changed it to final. Lastly, network images in a Flutter web app only load if the website allows it (CORS). picsum.photos and flutter.github.io both allow it, so the images show up in Chrome.

What I learned is that a widget is easier to reuse if it takes simple values instead of a specific class like AppNotification. Renaming the widgets to more general names made sense once they were used in more than one screen. I also learned that NestedScrollView is better than a fixed height when a screen has a header and tabs.
