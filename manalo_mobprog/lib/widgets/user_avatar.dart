import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'app_image.dart';

/// Profile picture widget.
/// Shows the user's photo when [imagePath] is given; otherwise falls back
/// to a colored circle with the user's initials.
/// Lab 3A: [imagePath] can be an asset or a network link. If it is empty
/// or the link is broken, the initials stay visible.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.userName,
    this.imagePath,
    this.radius = 20,
  });

  final String userName;
  final String? imagePath;
  final double radius;

  String get _initials {
    final parts = userName.trim().split(RegExp(r'\s+'));
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    final r = ScreenUtil().setSp(radius);
    final photo = imageProviderFrom(imagePath);
    return CircleAvatar(
      radius: r,
      backgroundColor: GZ_LIGHT_PRIMARY,
      foregroundImage: photo,
      // the initials underneath show through if the photo fails to load
      onForegroundImageError: photo == null ? null : (_, _) {},
      child: Text(
        _initials,
        style: TextStyle(
          color: GZ_DARK_PRIMARY,
          fontWeight: FontWeight.bold,
          fontSize: r * 0.8,
        ),
      ),
    );
  }
}
