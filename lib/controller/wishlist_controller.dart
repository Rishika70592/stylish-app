// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';

// class WishlistController extends GetxController {
//   final RxList<Map<String, dynamic>> wishlist = <Map<String, dynamic>>[].obs;

//   final FirebaseFirestore firestore = FirebaseFirestore.instance;
//   final FirebaseAuth auth = FirebaseAuth.instance;

//   String get userId => auth.currentUser?.uid ?? 'guest_user';

//   @override
//   void onInit() {
//     super.onInit();
//     fetchWishlistFromFirebase();
//   }

//   Future<void> fetchWishlistFromFirebase() async {
//     try {
//       final snapshot = await firestore
//           .collection('wishlists')
//           .doc(userId)
//           .collection('items')
//           .get();

//       wishlist.assignAll(snapshot.docs.map((doc) => doc.data()).toList());
//     } catch (e) {
//       print("Error fetching wishlist: $e");
//     }
//   }

//   Future<void> addToWishlist(Map<String, dynamic> product) async {
//     if (!isInWishlist(product['title'])) {
//       wishlist.add(product);
//       try {
//         await firestore
//             .collection('wishlists')
//             .doc(userId)
//             .collection('items')
//             .add(product);
//       } catch (e) {
//         print("Error adding to wishlist in Firestore: $e");
//       }
//     }
//   }

//   Future<void> removeFromWishlist(String title) async {
//     wishlist.removeWhere((item) => item['title'] == title);

//     try {
//       final snapshot = await firestore
//           .collection('wishlists')
//           .doc(userId)
//           .collection('items')
//           .where('title', isEqualTo: title)
//           .get();

//       for (var doc in snapshot.docs) {
//         await doc.reference.delete();
//       }
//     } catch (e) {
//       print("Error removing from wishlist in Firestore: $e");
//     }
//   }

//   // Check if product is already in wishlist
//   bool isInWishlist(String title) {
//     return wishlist.any((item) => item['title'] == title);
//   }

//   Future<void> clearWishlist() async {
//     wishlist.clear();
//     try {
//       final batch = firestore.batch();
//       final itemsRef = await firestore
//           .collection('wishlists')
//           .doc(userId)
//           .collection('items')
//           .get();

//       for (var doc in itemsRef.docs) {
//         batch.delete(doc.reference);
//       }
//       await batch.commit();
//     } catch (e) {
//       print("Error clearing wishlist in Firestore: $e");
//     }
//   }
// }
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
