import 'dart:convert';

import 'package:e_commerce_app/controller/category_controller.dart';
import 'package:e_commerce_app/product_detail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryPage extends StatelessWidget {
  final String categoryName;

  CategoryPage({required this.categoryName});

  final CategoryController controller = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    controller.fetchCategoryProducts(categoryName);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          categoryName,
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return Center(child: Text('No products found for $categoryName'));
        }

        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Container(
                      height: 40,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.pink,
                          border: Border.all(
                              color: const Color.fromARGB(255, 3, 46, 81))),
                      child: Center(
                          child: Text(
                        "Trending $categoryName Products",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ))),
                ),
              ),
              SizedBox(
                height: 140,
                child: PageView(
                  children: [
                    "assets/image copy 13.png",
                    "assets/image_copy_22.png",
                    "assets/image_copy_21.png",
                  ].map((image) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: AssetImage(image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Divider(),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: controller.products.length,
                  itemBuilder: (context, index) {
                    final product = controller.products[index];

                    return GestureDetector(
                      onTap: () {
                        Get.to(() => ProductDetailsScreen(),
                            arguments: product);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildProductImage(product['image'] ?? ''),

                            // Expanded(
                            //     child: Image.network(
                            //   "https://stylish-api-89my.onrender.com/uploads/${product['image']}",
                            //   fit: BoxFit.cover,
                            //   width: double.infinity,
                            // )),

                            Text(product["title"] ?? "",
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14)),
                            Text("₹${product["price"] ?? ""}",
                                style: const TextStyle(fontSize: 13)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text("Size: ${product["size"] ?? ""}",
                                    style: const TextStyle(fontSize: 12)),
                                const Spacer(),
                                Container(
                                  width: 14,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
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
      fit: BoxFit.cover,
    );
  } else {
    // URL image
    return Image.network(
      "https://stylish-api-89my.onrender.com/uploads/$image",
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.image_not_supported);
      },
    );
  }
}
