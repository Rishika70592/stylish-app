import 'package:e_commerce_app/services/product_services.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CategoryController extends GetxController {
  var products = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  String categoryName = '';

  @override
  void onInit() {
    super.onInit();
    fetchCategoryProducts(categoryName);
  }

  void setCategory(String name) {
    categoryName = name;
  }

  void fetchCategoryProducts(String categoryName) async {
    isLoading.value = true;
    try {
      final allProducts = await ProductService.getProducts();

      print("All Products: $allProducts");

      products.value = allProducts
          .cast<Map<String, dynamic>>()
          .where((p) =>
              p['category']?.toString().toLowerCase().trim() ==
              categoryName.toLowerCase().trim())
          .toList();

      print("Filtered Products: ${products.length}");
    } catch (e) {
      print("Error fetching category products: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
