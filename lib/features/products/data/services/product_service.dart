import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';
import '../models/product_model.dart';

class ProductService {
  const ProductService(this._api);

  final ApiClient _api;

  Future<List<ProductModel>> fetchProducts() async {
    final data = await _api.get(ApiConstants.products);
    if (data is! List || data.any((item) => item is! Map<String, dynamic>)) {
      throw const ApiException('Unexpected product data from the server.');
    }
    return data
        .cast<Map<String, dynamic>>()
        .map(ProductModel.fromJson)
        .toList();
  }
}
