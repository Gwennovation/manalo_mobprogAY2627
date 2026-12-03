import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'constants.dart';
import 'providers/notification_provider.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/notification_screen.dart';

void main() {
  runApp(
    // Makes the notification list available to every screen below it.
    ChangeNotifierProvider(
      create: (_) => NotificationProvider(),
      child: const Gwenzone(),
    ),
  );
}

class Gwenzone extends StatelessWidget {
  const Gwenzone({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: APP_TITLE, // Enhancement 4
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: GZ_PRIMARY),
            scaffoldBackgroundColor: const Color(0xFFF1F5F2),
          ),
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/notifications': (context) => const NotificationScreen(),
          },
        );
      },
    );
  }
}
