import 'dart:convert';
import 'dart:typed_data';

import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:e_commerce_app/controller/profile_controller.dart';
import 'package:e_commerce_app/order_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  final CartController cartController = Get.find<CartController>();
  final RxString selectedAddress = 'null'.obs;
  final RxString selectedPayment = 'Cash on Delivery'.obs;
  final TextEditingController addressController = TextEditingController();
  final TextEditingController promoController = TextEditingController();
  final ProfileController controller = Get.put(ProfileController());
  final RxDouble discount = 0.0.obs;

  void applyPromoCode() {
    final code = promoController.text.trim().toLowerCase();
    final total = cartController.totalAmount;

    if (code == "save10") {
      discount.value = total * 0.10;
    } else if (code == "flat50") {
      discount.value = 50.0;
    } else {
      discount.value = 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            "Checkout",
            style: TextStyle(fontSize: 20),
          )),
      body: Obx(() {
        final cartItems = cartController.cartItems;
        final data = controller.userData;
        final addresses =
            (data['addresses'] != null && data['addresses'] is List<dynamic>)
                ? List<String>.from(data['addresses'])
                : <String>[];
        return cartItems.isEmpty
            ? const Center(child: Text("Your cart is empty"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Order Summary",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cartItems.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (_, index) {
                        final item = cartItems[index];
                        // final imagePath = item['image'];
                        final quantity = item['quantity'] ?? 1;
                        final price = (item['price'] as num?) ?? 0;

                        return ListTile(
                          leading: const Icon(Icons.favorite,
                              size: 40, color: Colors.pinkAccent),

                          // Image.memory(
                          //     item['image'] is Uint8List
                          //         ? item['image']
                          //         : Uint8List.fromList(const Base64Decoder()
                          //             .convert(item['image'])),
                          //     width: 60),
                          title: Text(item['name'] ?? ''),
                          subtitle: Text("Qty: $quantity"),
                          trailing:
                              Text("₹${(price * quantity).toStringAsFixed(2)}"),
                        );
                      },
                    ),
                    const Divider(height: 30),
                    const Text("Promo Code",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: promoController,
                            decoration: InputDecoration(
                              hintText: "Enter promo code",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: applyPromoCode,
                          child: const Text("Apply"),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Text("Select Delivery Addresses:",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 10),
                    addresses.isEmpty
                        ? const Text("No addresses added.")
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: addresses
                                .map((addr) => Obx(() => RadioListTile<String>(
                                      value: addr,
                                      groupValue: selectedAddress.value,
                                      onChanged: (val) {
                                        selectedAddress.value = val!;
                                      },
                                      title: Text(addr),
                                    )))
                                .toList(),
                          ),
                    const SizedBox(height: 16),
                    const SizedBox(height: 16),
                    const Text("Payment Method",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    RadioListTile(
                      title: const Text("Cash on Delivery"),
                      value: "Cash on Delivery",
                      groupValue: selectedPayment.value,
                      onChanged: (val) =>
                          selectedPayment.value = val.toString(),
                    ),
                    RadioListTile(
                      title: const Text("UPI (Mock)"),
                      value: "UPI",
                      groupValue: selectedPayment.value,
                      onChanged: (val) =>
                          selectedPayment.value = val.toString(),
                    ),
                    const SizedBox(height: 12),
                    Obx(() {
                      final total = cartController.totalAmount;
                      final finalAmount =
                          (total - discount.value).clamp(0, double.infinity);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              const Text("Subtotal:",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500)),
                              const Spacer(),
                              Text("₹${total.toStringAsFixed(2)}"),
                            ],
                          ),
                          if (discount.value > 0)
                            Row(
                              children: [
                                const Text("Discount:",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500)),
                                const Spacer(),
                                Text("- ₹${discount.value.toStringAsFixed(2)}"),
                              ],
                            ),
                          const Divider(),
                          Row(
                            children: [
                              const Text("Total:",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const Spacer(),
                              Text("₹${finalAmount.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      );
                    }),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 237, 47, 110)),
                        onPressed: () {
                          if (selectedAddress.value.isEmpty) {
                            Get.snackbar("No Address Selected",
                                "Please select a delivery address.",
                                backgroundColor: Colors.red,
                                colorText: Colors.white);
                            return;
                          }

                          // Use the selected address for order processing
                          print("Selected Address: ${selectedAddress.value}");
                          Get.to(OrderConfirmPage());
                          Get.snackbar("Order Placed",
                              "Your order has been placed successfully!",
                              backgroundColor: Colors.green,
                              colorText: Colors.white);
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text("Place Order",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
      }),
    );
  }
}
