import 'package:get/get.dart';

import '../../data/repositories/product_repository_impl.dart';
import '../../data/services/product_service.dart';
import '../../domain/repositories/product_repository.dart';
import '../controllers/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductService(Get.find()));
    Get.lazyPut<ProductRepository>(() => ProductRepositoryImpl(Get.find()));
    Get.lazyPut(() => ProductController(Get.find()));
  }
}
