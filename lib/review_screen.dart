import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:e_commerce_app/controller/review_controller.dart';

class ReviewScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController commentController = TextEditingController();
  final RxInt selectedRating = 0.obs;

  ReviewScreen({super.key, required String productTitle});

  final ReviewController reviewController = Get.put(ReviewController());

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> product = Get.arguments ?? {};
    final String productTitle = product['title']?.toString() ?? 'Untitled';
    final String productId = product['id']?.toString() ?? '';

    // Fetch reviews on load
    reviewController.fetchReviews(productId);

    return Scaffold(
      appBar: AppBar(
        title: Text("Reviews for $productTitle"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// --- Average Rating + Count ---
            Obx(() {
              final avg = reviewController.averageRating.value;
              final count = reviewController.reviews.length;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (count > 0)
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          "$avg / 5.0",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 6),
                        Text("($count reviews)",
                            style: const TextStyle(color: Colors.grey)),
                      ],
                    )
                  else
                    const Text("No reviews yet.",
                        style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                ],
              );
            }),

            /// --- Name Field ---
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                  labelText: "Your Name", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),

            /// --- Comment Field ---
            TextField(
              controller: commentController,
              decoration: const InputDecoration(
                  labelText: "Your Review", border: OutlineInputBorder()),
              maxLines: 2,
            ),
            const SizedBox(height: 10),

            /// --- Star Rating Selector ---
            Row(
              children: [
                const Text("Rating: "),
                Obx(() => Row(
                      children: List.generate(5, (index) {
                        return IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () => selectedRating.value = index + 1,
                          icon: Icon(
                            Icons.star,
                            color: selectedRating.value > index
                                ? Colors.amber
                                : Colors.grey[300],
                          ),
                        );
                      }),
                    )),
              ],
            ),
            const SizedBox(height: 10),

            /// --- Submit Button ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color.fromARGB(255, 237, 47, 110),
                ),
                onPressed: () async {
                  final name = nameController.text.trim();
                  final comment = commentController.text.trim();
                  final rating = selectedRating.value;

                  if (name.isEmpty || comment.isEmpty || rating == 0) {
                    Get.snackbar("Error", "Please complete all fields.");
                    return;
                  }

                  await reviewController.addReview(
                    productId,
                    name,
                    comment,
                    rating,
                  );

                  nameController.clear();
                  commentController.clear();
                  selectedRating.value = 0;

                  Get.snackbar("Success", "Review submitted!");
                },
                child: const Text(
                  "Submit Review",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),

            /// --- Review List Title ---
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("All Reviews",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),

            /// --- Review List ---
            Expanded(
              child: Obx(() {
                final reviews = reviewController.reviews;
                if (reviews.isEmpty) {
                  return const Center(child: Text("No reviews yet."));
                }

                return ListView.separated(
                  itemCount: reviews.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, index) {
                    final review = reviews[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(review['user']),
                      subtitle: Text(review['comment']),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(5, (i) {
                          return Icon(Icons.star,
                              size: 16,
                              color: i < review['rating']
                                  ? Colors.amber
                                  : Colors.grey[300]);
                        }),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
