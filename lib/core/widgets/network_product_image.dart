import 'package:flutter/material.dart';

/// Product photo on white, with loading and failure placeholders.
class NetworkProductImage extends StatelessWidget {
  const NetworkProductImage(this.url, {super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.contain,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      errorBuilder: (context, error, stackTrace) =>
          const Center(child: Icon(Icons.broken_image_outlined, size: 40)),
    );
  }
}
