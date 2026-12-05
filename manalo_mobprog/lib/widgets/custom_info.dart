import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'user_avatar.dart';

/// Lab 3A: formerly NotificationTile (notification.dart). It no longer
/// knows about notifications, it just shows a picture or icon with a few
/// lines of text. That way the same widget draws the notification list
/// and the About tab of the profile.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    this.message,
    this.post,
    this.description,
    this.time,
    this.imageUrl,
    this.icon,
    this.badgeIcon,
    this.badgeColor = GZ_PRIMARY,
    this.highlighted = false,
    this.showMenu = false,
    this.onTap,
  });

  final String name; // bold text
  final String? message; // normal text after the name
  final String? post;
  final String? description;
  final String? time;
  final String? imageUrl; // asset or network; empty -> initials
  final Widget? icon; // used instead of a picture
  final IconData? badgeIcon; // small circle on the picture
  final Color badgeColor;
  final bool highlighted; // e.g. an unread notification
  final bool showMenu; // the "..." on the right
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: highlighted ? GZ_TEXT_COLOR_WHITE : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _leading(),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(13),
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(
                            text: name,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          if (message != null) TextSpan(text: ' $message'),
                        ],
                      ),
                    ),
                    // Optional lines only appear when they have a value.
                    if (post != null)
                      CustomText(
                        text: post!,
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                    if (description != null)
                      CustomText(
                        text: description!,
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.black87,
                      ),
                    if (time != null) ...[
                      SizedBox(height: ScreenUtil().setHeight(2)),
                      CustomText(
                        text: time!,
                        fontSize: ScreenUtil().setSp(11),
                        color: highlighted ? GZ_PRIMARY : Colors.grey,
                        fontWeight: highlighted
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ],
                  ],
                ),
              ),
              if (showMenu) const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }

  /// An icon if one was given, otherwise the picture (asset, network, or
  /// initials as the fallback), with an optional badge in the corner.
  Widget _leading() {
    final size = ScreenUtil().setSp(50);
    final Widget picture = icon != null
        ? Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: GZ_TEXT_COLOR_WHITE,
              shape: BoxShape.circle,
            ),
            child: IconTheme(
              data: const IconThemeData(color: GZ_PRIMARY),
              child: Center(child: icon),
            ),
          )
        : UserAvatar(userName: name, imagePath: imageUrl, radius: 25);
    if (badgeIcon == null) return picture;

    final badge = ScreenUtil().setSp(18);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        picture,
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: badge,
            height: badge,
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Icon(badgeIcon, size: badge * 0.55, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
