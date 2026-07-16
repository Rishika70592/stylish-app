import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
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

  Future<void> addToWishlist(
      Map<String, dynamic> product, dynamic firestore, dynamic userId) async {
    if (!isInWishlist(product['title'])) {
      wishlist.add(product);
      try {
        await firestore
            .collection('wishlists')
            .doc(userId)
            .collection('items')
            .add(product);
        await FirebaseInAppMessaging.instance
            .triggerEvent("product added to cart");
      } catch (e) {
        print("Error adding to wishlist in Firestore: $e");
      }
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
