// import 'dart:convert';
// import 'dart:typed_data';

import 'dart:convert';

import 'package:e_commerce_app/controller/wishlist_controller.dart';
import 'package:e_commerce_app/product_detail.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishlistScreen extends StatelessWidget {
  final WishlistController wishlistController = Get.find();
  WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            "My Wishlist",
            style: TextStyle(fontSize: 20),
          )),
      body: Obx(() {
        if (wishlistController.wishlist.isEmpty) {
          return const Center(child: Text("No items in your wishlist."));
        }

        return ListView.builder(
          itemCount: wishlistController.wishlist.length,
          itemBuilder: (_, index) {
            final item = wishlistController.wishlist[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                // leading: Image.memory(
                //     item["image"] is Uint8List
                //         ? item['image']
                //         : Uint8List.fromList(
                //             const Base64Decoder().convert(item['image']),
                //           ),
                //     width: 50,
                //     fit: BoxFit.cover),
                leading: const Icon(Icons.favorite,
                    size: 40, color: Colors.pinkAccent),
                title: Text(item["name"]),
                subtitle: Text("₹${item["price"]}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    FirebaseInAppMessaging.instance
                        .triggerEvent("add_to_wishlist");
                    wishlistController
                        .removeFromWishlist(item["wishlistItemId"]);
                  },
                ),
                onTap: () {
                  Get.to(() => ProductDetailsScreen(), arguments: item);
                },
              ),
            );
          },
        );
      }),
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
