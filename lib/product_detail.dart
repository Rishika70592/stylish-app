import 'dart:convert';

import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:e_commerce_app/controller/review_controller.dart';
import 'package:e_commerce_app/controller/wishlist_controller.dart';
import 'package:e_commerce_app/review_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();

  final WishlistController wishlistController = Get.find<WishlistController>();
  final ReviewController reviewController = Get.find();

  ProductDetailsScreen({super.key});

  final RxString selectedSize = ' '.obs;
  final Rx<Color> selectedColor = Colors.black.obs;

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> product = Get.arguments ?? {};
    final String productId = product['id']?.toString() ?? '';
    reviewController.fetchReviews(productId);

    print("Product passes: $product");

    final String title = product['name']?.toString() ?? 'Untitled';
    //final String base64Image = product['image']?.toString() ?? '';
    final dynamic rawPrice = product['price'];
    final double price = rawPrice is int
        ? rawPrice.toDouble()
        : double.tryParse(rawPrice.toString()) ?? 0.0;

    final int rating = int.tryParse(product['rating']?.toString() ?? '0') ?? 0;
    final String description =
        product['description']?.toString() ?? 'No description';

    final String size = product['size']?.toString() ?? 'Free';
    //
    // Uint8List imageBytes;
    // try {
    //   imageBytes = base64Decode(base64Image);
    // } catch (_) {
    //   imageBytes = Uint8List(0);
    // }
    // Color color;
    // try {
    //   color = Color(int.parse(hexColor.replaceAll('#', '0xFF')));
    // } catch (_) {
    //   color = Colors.grey;
    // }
    selectedSize.value = size;
    // selectedColor.value = color;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Obx(() {
            final String productName =
                product['name']?.toString() ?? 'Untitled';
            final isWished = wishlistController.isInWishlist(productName);
            return IconButton(
              icon: Icon(
                isWished ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () {
                if (isWished) {
                  wishlistController.removeFromWishlist(title);
                } else {
                  wishlistController.addToWishlist(product);

                  Get.snackbar("Wishlist", "$title added to wishlist!");
                }
              },
            );
          })
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildProductImage(product['image'] ?? ''),
              const SizedBox(height: 16),
              Text(title,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Text(description,
                  style: const TextStyle(
                    fontSize: 16,
                  )),
              Text("₹${price.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 15, color: Colors.black)),
              const SizedBox(height: 10),
              Obx(() {
                //final rating = reviewController.averageRating.value;
                final reviewCount = reviewController.reviews.length;

                return Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    //
                    const SizedBox(width: 6),
                    Text(
                      "($reviewCount reviews)",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                );
              }),
              if (rating > 0) ...[
                Row(
                  children: List.generate(5, (i) {
                    return Icon(
                      Icons.star,
                      size: 18,
                      color: i < rating ? Colors.amber : Colors.grey[300],
                    );
                  }),
                ),
              ] else ...[
                const Text("No ratings yet",
                    style: TextStyle(color: Colors.grey)),
              ],
              const SizedBox(height: 20),
              const Text("Select Size",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Obx(
                () => Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 237, 47, 110),
                    border:
                        Border.all(color: Color.fromARGB(255, 237, 47, 110)),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    selectedSize.value,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              // const Text("Select Color",
              //     style: TextStyle(fontWeight: FontWeight.bold)),
              // Obx(
              //   () => Container(
              //     margin: const EdgeInsets.all(8),
              //     padding: const EdgeInsets.all(4),
              //     decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       color: selectedColor.value,
              //       border: Border.all(color: Colors.black, width: 2),
              //     ),
              //     child: CircleAvatar(backgroundColor: color, radius: 12),
              //   ),
              // ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final productToAdd = Map<String, dynamic>.from(product);
                    productToAdd['size'] = selectedSize.value;
                    // productToAdd['color'] =
                    //     selectedColor.value.value;

                    cartController.addToCart(productToAdd);

                    Get.snackbar("Cart", "$title added to cart");
                  },
                  icon: const Icon(Icons.shopping_bag_outlined,
                      color: Colors.white),
                  label: const Text("Add to Bag",
                      style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Color.fromARGB(255, 237, 47, 110),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                  onPressed: () {
                    Get.to(
                        () => ReviewScreen(
                              productTitle: '',
                            ),
                        arguments: {
                          'id': product['id'],
                          'title': product['title'],
                        });
                  },
                  child: Text("View Reviews"))
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildProductImage(String image) {
  if (image.startsWith("data:image")) {
    // Base64 image
    final base64Str = image.split(',')[1];
    final bytes = base64Decode(base64Str);
    return Image.memory(
      bytes,
      height: 450,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  } else {
    // URL image
    return Image.network(
      "https://stylish-api-89my.onrender.com/uploads/$image",
      height: 450,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.image_not_supported, size: 100);
      },
    );
  }
}
