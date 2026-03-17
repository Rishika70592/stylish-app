
import 'package:get/get.dart';
import '../services/wishlist_services.dart';

class WishlistController extends GetxController {
  var wishlist = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchWishlist();
  }

  Future fetchWishlist() async {
    try {
      final data = await WishlistService.getWishlist();

      wishlist.value = List<Map<String, dynamic>>.from(data["items"]);
    } catch (e) {
      print("Wishlist fetch error: $e");
    }
  }

  Future addToWishlist(Map product) async {
    try {
      await WishlistService.addWishlist(product["_id"]);

      fetchWishlist();
    } catch (e) {
      print("Add wishlist error: $e");
    }
  }

  Future removeFromWishlist(String wishlistItemId) async {
    try {
      await WishlistService.removeWishlist(wishlistItemId);

      fetchWishlist();
    } catch (e) {
      print("Remove wishlist error: $e");
    }
  }

  bool isInWishlist(String title) {
    return wishlist.any((item) => item["name"] == title);
  }
}
