// import 'dart:convert';
// import 'dart:typed_data';

import 'package:e_commerce_app/controller/wishlist_controller.dart';
import 'package:e_commerce_app/product_detail.dart';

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
