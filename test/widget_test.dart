import 'package:flutter_test/flutter_test.dart';
import 'package:shopease/core/network/api_exception.dart';
import 'package:shopease/features/products/data/models/product_model.dart';
import 'package:shopease/features/products/domain/entities/product.dart';
import 'package:shopease/features/products/domain/repositories/product_repository.dart';
import 'package:shopease/features/products/presentation/controllers/product_controller.dart';

class _FakeRepository implements ProductRepository {
  bool fail = false;

  @override
  Future<List<Product>> getProducts() async {
    if (fail) throw const ApiException('offline');
    return [
      ProductModel.fromJson({'id': 1, 'title': 'Blue Shirt', 'price': 10}),
    ];
  }
}

void main() {
  test('model tolerates a missing rating', () {
    final product = ProductModel.fromJson({'id': 1, 'price': 5});
    expect(product.price, 5.0);
    expect(product.reviewCount, 0);
  });

  test('search filters by title and errors keep old data', () async {
    final repository = _FakeRepository();
    final controller = ProductController(repository);
    await controller.fetchProducts();

    controller.searchQuery.value = 'shirt';
    expect(controller.filteredProducts, hasLength(1));
    controller.searchQuery.value = 'phone';
    expect(controller.filteredProducts, isEmpty);

    repository.fail = true;
    await controller.fetchProducts();
    expect(controller.errorMessage.value, 'offline');
    expect(controller.products, hasLength(1));
  });
}
