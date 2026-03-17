import 'package:get/get.dart';
import '../services/review_services.dart';

class ReviewController extends GetxController {
  var reviews = [].obs;
  var averageRating = 0.0.obs;
  var isLoading = false.obs;

  Future<void> fetchReviews(String productId) async {
    try {
      isLoading.value = true;

      final data = await ReviewService.getReviews(productId);

      averageRating.value = (data['averageRating'] ?? 0).toDouble();

      reviews.value = (data['reviews'] as List).map((r) {
        return {
          "user": r['userName'],
          "comment": r['comment'],
          "rating": r['rating'],
          "date": r['createdAt'],
        };
      }).toList();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addReview(
    String productId,
    String name,
    String comment,
    int rating,
  ) async {
    try {
      isLoading.value = true;

      await ReviewService.addReview(productId, name, comment, rating);

      await fetchReviews(productId); // refresh

      Get.snackbar("Success", "Review added!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
