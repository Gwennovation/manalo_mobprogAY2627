import 'package:flutter/material.dart';

/// Lab 3A, Enhancement 1: one place that decides how a picture is loaded,
/// so the post cards, notifications and profile all work the same way.
///   'https://...'          -> network image
///   'assets/images/...'    -> asset image
///   null / '' / bad link   -> fallback
bool isNetworkImage(String path) =>
    path.startsWith('http://') || path.startsWith('https://');

/// For widgets that take an ImageProvider (like CircleAvatar).
/// Returns null when there is no picture, so the caller can show its own
/// fallback.
ImageProvider? imageProviderFrom(String? path) {
  if (path == null || path.trim().isEmpty) return null;
  return isNetworkImage(path) ? NetworkImage(path) : AssetImage(path);
}

class AppImage extends StatelessWidget {
  const AppImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallback; // shown when the path is empty or fails to load

  @override
  Widget build(BuildContext context) {
    final src = path?.trim() ?? '';
    final fallbackBox = SizedBox(
      width: width,
      height: height,
      child: fallback ?? const Placeholder(),
    );
    if (src.isEmpty) return fallbackBox;

    if (isNetworkImage(src)) {
      return Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        // light grey box while the picture downloads
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : Container(width: width, height: height, color: Colors.grey[200]),
        errorBuilder: (context, error, stackTrace) => fallbackBox,
      );
    }
    return Image.asset(
      src,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallbackBox,
    );
  }
}
