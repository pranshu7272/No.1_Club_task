import 'package:get/get.dart';

import '../../features/home/home_view.dart';
import '../../features/products/presentation/bindings/product_binding.dart';
import '../../features/products/presentation/views/product_details_view.dart';
import 'app_routes.dart';

export 'app_routes.dart';

abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => const ProductDetailsView(),
    ),
  ];
}
