import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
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

  Future<void> addToCart(Map<String, dynamic> productToAdd) async {
    try {
      cartItems.add(productToAdd);

      totalAmount.value = cartItems.fold(
        0,
        (sum, item) => sum + (double.tryParse(item['price'].toString()) ?? 0),
      );

      await FirebaseInAppMessaging.instance
          .triggerEvent("product added to cart");

      print("Product added to cart");
    } catch (e) {
      print("Add cart error: $e");
    }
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
}
