import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';

/// One button widget for the three button styles, picked with
/// [buttonType]: 'elevated' (default), 'outlined' or 'text'.
/// The snippet's version changes its own fields inside build() (and needs
/// `// ignore: must_be_immutable`), so here the fields are final and the
/// type is lowercased into a local variable instead.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final type = buttonType.toLowerCase();
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final label = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: fontColor,
    );

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
        ),
        child: label,
      );
    } else if (type == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(padding: padding, shape: shape),
        child: label,
      );
    } else {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(padding: padding, shape: shape),
        child: label,
      );
    }
  }
}
