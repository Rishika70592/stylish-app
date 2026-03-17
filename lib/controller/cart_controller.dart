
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

  Future addToCart(Map product) async {
    try {
      await CartService.addToCart(
        product["_id"],
        1,
      );

      fetchCart();
    } catch (e) {
      print("Add cart error: $e");
    }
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
