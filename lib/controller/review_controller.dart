import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  final RxList<Map<String, dynamic>> reviews = <Map<String, dynamic>>[].obs;

  final RxDouble averageRating = 0.0.obs;

  Future<void> fetchReviews(String productId) async {
    final snapshot = await FirebaseFirestore.instance
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .get();

    reviews.value = snapshot.docs.map((doc) => doc.data()).toList();
  }

  Future<void> addReview(
      String productId, String user, String comment, int rating) async {
    final review = {
      'user': user,
      'comment': comment,
      'rating': rating,
    };

    try {
      await FirebaseFirestore.instance
          .collection('products')
          .doc(productId)
          .collection('reviews')
          .add(review);
      print("Review added.");
    } catch (e) {
      print("🔥 Error adding review: $e");
    }

    reviews.add(review);
    await updateAverageRating(productId);
  }

  Future<void> updateAverageRating(String productId) async {
    try {
      final reviewSnapshot = await FirebaseFirestore.instance
          .collection('products')
          .doc(productId)
          .collection('reviews')
          .get();

      if (reviewSnapshot.docs.isEmpty) {
        await FirebaseFirestore.instance
            .collection('products')
            .doc(productId)
            .update({'rating': 0});
        return;
      }

      int totalRating = 0;
      int validRatingsCount = 0;

      for (var doc in reviewSnapshot.docs) {
        final rating = doc.data()['rating'];
        if (rating is int) {
          totalRating += rating;
          validRatingsCount++;
        } else if (rating is double) {
          totalRating += rating.round();
          validRatingsCount++;
        }
      }

      if (validRatingsCount == 0) return;

      final averageRating = totalRating / validRatingsCount;

      await FirebaseFirestore.instance
          .collection('products')
          .doc(productId)
          .update({'rating': averageRating.round()});
    } catch (e) {
      print("Error updating average rating: $e");
    }
  }
}
