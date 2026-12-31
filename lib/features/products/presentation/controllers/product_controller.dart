import 'package:get/get.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductController extends GetxController {
  ProductController(this._repository);

  final ProductRepository _repository;

  final products = <Product>[].obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;
  final errorMessage = RxnString();

  List<Product> get filteredProducts {
    final query = searchQuery.value.trim().toLowerCase();
    return products
        .where((product) => product.title.toLowerCase().contains(query))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  /// Used for the first load, retry and pull-to-refresh.
  /// Existing products stay on screen if a refresh fails.
  Future<void> fetchProducts() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = null;
    try {
      products.assignAll(await _repository.getProducts());
    } on ApiException catch (error) {
      errorMessage.value = error.message;
    } catch (_) {
      errorMessage.value = 'Something went wrong. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}
