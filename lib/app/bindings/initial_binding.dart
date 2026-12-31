import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../core/network/api_client.dart';

/// App-wide dependencies.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(ApiClient(http.Client()), permanent: true);
  }
}
