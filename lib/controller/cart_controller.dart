import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final RxList<Map<String, dynamic>> cartItems = <Map<String, dynamic>>[].obs;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    fetchCartFromFirebase();
  }

  String get userId => auth.currentUser?.uid ?? 'guest_user';

  Future<void> addToCart(Map<String, dynamic> product) async {
    cartItems.add(product);
    await firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .add(product);
  }

  Future<void> removeFromCart(Map<String, dynamic> product) async {
    cartItems.remove(product);

    final snapshot = await firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .where('title', isEqualTo: product['title'])
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  Future<void> fetchCartFromFirebase() async {
    final snapshot = await firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .get();

    cartItems.assignAll(snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<void> clearCart() async {
    cartItems.clear();
    final batch = firestore.batch();
    final itemsRef = await firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .get();

    for (var doc in itemsRef.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  double get totalPrice =>
      cartItems.fold(0.0, (sum, item) => sum + (item['price'] ?? 0.0));
}
