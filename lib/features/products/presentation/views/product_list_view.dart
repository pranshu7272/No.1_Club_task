import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/status_view.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_grid.dart';
import '../widgets/product_search_field.dart';

class ProductListView extends GetView<ProductController> {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopEase'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: ProductSearchField(
              onChanged: (value) => controller.searchQuery.value = value,
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await controller.fetchProducts();
          final error = controller.errorMessage.value;
          if (error != null && controller.products.isNotEmpty) {
            Get.snackbar(
              'Refresh failed',
              error,
              snackPosition: SnackPosition.BOTTOM,
            );
          }
        },
        child: Obx(
          () => CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [_content()],
          ),
        ),
      ),
    );
  }

  Widget _content() {
    // Read every Rx value here so Obx tracks all of them.
    final loading = controller.isLoading.value;
    final error = controller.errorMessage.value;
    final items = controller.filteredProducts;
    final hasData = controller.products.isNotEmpty;

    if (!hasData && loading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (!hasData && error != null) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: StatusView(
          icon: Icons.cloud_off_outlined,
          message: error,
          actionLabel: 'Try again',
          onAction: controller.fetchProducts,
        ),
      );
    }
    if (items.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: StatusView(
          icon: Icons.search_off,
          message: 'No products found.',
        ),
      );
    }
    return ProductGrid(products: items);
  }
}
