import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../services/product_service.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._service);

  final ProductService _service;

  @override
  Future<List<Product>> getProducts() => _service.fetchProducts();
}
