import 'dart:convert';

import 'package:e_commerce_app/checkout_screen.dart';
import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final CartController cartController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "My Cart",
          style: TextStyle(fontSize: 20),
        ),
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("Your cart is empty 😕"));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.cartItems.length,
                itemBuilder: (_, index) {
                  final item = cartController.cartItems[index];
                  return ListTile(
                    // leading: Image.memory(
                    //     item['image'] is Uint8List
                    //         ? item['image']
                    //         : Uint8List.fromList(
                    //             const Base64Decoder().convert(item['image'])),
                    //     width: 60),
                    leading: const Icon(Icons.favorite,
                        size: 40, color: Colors.pinkAccent),
                    title: Text(item['name']),
                    subtitle: Text("₹${item['price']} x 1"),
                    trailing: Column(
                      children: [
                        IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              FirebaseInAppMessaging.instance
                                  .triggerEvent("add_to_cart");
                              cartController.removeFromCart(item["cartItemId"]);
                              ;
                            }),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text("Total:",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Text(
                          "₹${cartController.totalAmount.value.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.to(() => CheckoutScreen());
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 237, 47, 110)),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text("Checkout",
                            style:
                                TextStyle(fontSize: 16, color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
      height: 60,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  } else {
    return Image.network(
      "https://stylish-api-89my.onrender.com/uploads/$image",
      height: 60,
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
