import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/widgets/network_product_image.dart';
import '../../../../core/widgets/status_view.dart';
import '../../domain/entities/product.dart';
import '../widgets/rating_badge.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Get.arguments;
    return Scaffold(
      appBar: AppBar(title: const Text('Product details')),
      body: product is Product
          ? _Details(product)
          : const StatusView(
              icon: Icons.error_outline,
              message: 'Product not available.',
            ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details(this.product);

  final Product product;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 700;
        final image = Container(
          height: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Hero(
            tag: 'product-${product.id}',
            child: NetworkProductImage(product.image),
          ),
        );
        final info = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.category,
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 6),
            Text(product.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            RatingBadge(rating: product.rating, count: product.reviewCount),
            const SizedBox(height: 12),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Text(product.description, style: const TextStyle(height: 1.5)),
          ],
        );
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: image),
                      const SizedBox(width: 24),
                      Expanded(child: info),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [image, const SizedBox(height: 20), info],
                  ),
          ),
        );
      },
    );
  }
}
