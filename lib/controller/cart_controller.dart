import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../services/cart_services.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;
  var totalAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCart();
  }

  Future fetchCart() async {
    try {
      final data = await CartService.getCart();

      cartItems.value = List<Map<String, dynamic>>.from(data["items"]);
      totalAmount.value = (data["totalAmount"] ?? 0).toDouble();
    } catch (e) {
      print("Cart fetch error: $e");
    }
  }

  Future<void> fetchCartFromFirebase(dynamic firestore, dynamic userId) async {
    final snapshot = await firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .get();

    cartItems.assignAll(snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future removeFromCart(String cartItemId) async {
    try {
      await CartService.removeCartItem(cartItemId);

      fetchCart();
    } catch (e) {
      print("Remove cart error: $e");
    }
  }

  void addToCart(Map<String, dynamic> productToAdd) {}
}
