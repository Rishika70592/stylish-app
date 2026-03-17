import 'package:get/get.dart';
import '../services/product_services.dart';

class CategoryController extends GetxController {
  var products = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  void fetchCategoryProducts(String categoryName) async {
    isLoading.value = true;
    try {
      final allProducts = await ProductService.getProducts();
      products.value = allProducts
          .cast<Map<String, dynamic>>()
          .where((p) => p['category'] == categoryName)
          .toList();
    } catch (e) {
      print("Error fetching category products: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
