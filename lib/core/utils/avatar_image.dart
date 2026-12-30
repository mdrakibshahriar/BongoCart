import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AvatarImage extends StatelessWidget {
  final String? imageUrl;
  final double size;

  const AvatarImage({super.key, required this.imageUrl, this.size = 45});

  Widget _fallback() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.storefront_rounded,
        size: size * 0.55,
        color: Colors.grey.shade600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();

    if (url == null ||
        url.isEmpty ||
        Uri.tryParse(url)?.hasAbsolutePath != true ||
        !(url.startsWith('https://') || url.startsWith('http://'))) {
      return _fallback();
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,

        // Reduce memory usage for small avatars.
        memCacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),

        placeholder: (context, url) => _fallback(),

        errorWidget: (context, url, error) => _fallback(),

        fadeInDuration: const Duration(milliseconds: 150),
      ),
    );
  }
}
