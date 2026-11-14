import 'package:bongocart/core/constant/app_constant.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageViewer extends StatefulWidget {
  final String imageUrl;
  const ImageViewer({super.key, required this.imageUrl});

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> {
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: widget.imageUrl,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          //borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      placeholder: (context, url) => Center(
        child: Transform.scale(scale: 0.5, child: CircularProgressIndicator()),
      ),
      errorWidget: (context, url, error) => Image.asset(AppConstant.noProduct),
    );
  }
}
