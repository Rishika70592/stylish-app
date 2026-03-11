import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  var products = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  get selectcategory => null;

  void fetchCategoryProducts(String categoryName) async {
    isLoading.value = true;
    try {
      final query = await FirebaseFirestore.instance
          .collection('products')
          .where('category', isEqualTo: categoryName)
          .get();

      products.value = query.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      print("Error fetching category products: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
