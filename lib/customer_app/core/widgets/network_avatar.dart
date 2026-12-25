import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../shared/constants/app_colors.dart';
import '../../../shared/constants/image_addresses.dart';

class NetworkAvatar extends StatelessWidget {
  final String url;
  final double size;
  final String fallbackAsset;

  const NetworkAvatar({
    super.key,
    required this.url,
    this.size = 100,
    this.fallbackAsset = depressionPic,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Image.asset(fallbackAsset, fit: BoxFit.cover);
    final cacheSize = (size * MediaQuery.devicePixelRatioOf(context)).round();

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: url.isEmpty
            ? placeholder
            : CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          memCacheWidth: cacheSize,
          memCacheHeight: cacheSize,
          placeholder: (context, _) => Container(
            color: AppColors.surfaceAlt(context),
            child: const Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          errorWidget: (_, _, _) => placeholder,
        ),
      ),
    );
  }
}