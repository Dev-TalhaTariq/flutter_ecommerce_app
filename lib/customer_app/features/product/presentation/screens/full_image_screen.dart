import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FullImageScreen extends StatelessWidget {
  final String imageUrl;
  final String? heroTag;

  const FullImageScreen({super.key, required this.imageUrl, this.heroTag});

  bool get _isNetwork =>
      imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    final img = _isNetwork
        ? Image.network(imageUrl,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const Icon(Icons.broken_image,
            color: Colors.white54, size: 100))
        : Image.asset(imageUrl, fit: BoxFit.contain);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 0.8,
          maxScale: 4.0,
          child: heroTag != null
              ? Hero(tag: heroTag!, child: img)
              : img,
        ),
      ),
    );
  }
}