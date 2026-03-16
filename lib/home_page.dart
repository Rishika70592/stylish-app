import 'dart:convert';

import 'package:e_commerce_app/account_screen.dart';
import 'package:e_commerce_app/cart_screen.dart';
import 'package:e_commerce_app/category_page.dart';
import 'package:e_commerce_app/search_page.dart';
import 'package:e_commerce_app/wishlist_screen.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/product_detail.dart';

import 'package:get/get.dart';
// import 'dart:convert';
// import 'package:get/get.dart';
import 'package:http/http.dart' as http;

// class HomePageController extends GetxController {
//   var searchQuery = ''.obs;
// }
class HomePageController extends GetxController {
  var searchQuery = ''.obs;
  var products = [].obs;
  var isLoading = true.obs;

  final String baseUrl = "https://stylish-api-89my.onrender.com/v1";

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);

      final response = await http.get(Uri.parse("$baseUrl/products"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          products.value = data["products"];
        } else {
          Get.snackbar("Error", "Failed to load products");
        }
      } else {
        Get.snackbar("Error", "Server error");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  // void fetchProducts() async {
  //   try {
  //     isLoading(true);

  //     final response = await http.get(Uri.parse("$baseUrl/products"));

  //     final data = jsonDecode(response.body);

  //     products.value = data["products"];
  //   } catch (e) {
  //     print(e);
  //   } finally {
  //     isLoading(false);
  //   }
  // }
}

class HomePage extends StatelessWidget {
  final HomePageController controller = Get.put(HomePageController());
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> categories = [
    {"name": "Beauty", "image": "assets/image copy 8.png"},
    {"name": "Fashion", "image": "assets/image copy 9.png"},
    {"name": "Kids", "image": "assets/image copy 10.png"},
    {"name": "Mens", "image": "assets/image copy 11.png"},
    {"name": "Womens", "image": "assets/image copy 12.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/image.png',
              height: 30,
            ),
            const SizedBox(width: 8),
            const Text("Stylish",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/image copy 6.png'),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: searchController,
              readOnly: true,
              onTap: () {
                Get.to(() => SearchPage());
              },
              decoration: InputDecoration(
                hintText: "Search any product...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),

            //Category
            const SizedBox(height: 20),
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                          () => CategoryPage(categoryName: category["name"]!));
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(category["image"]!),
                          backgroundColor: Colors.grey[300],
                        ),
                        SizedBox(height: 4),
                        Text(category["name"]!, style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
//banner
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

            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 108, 167, 215),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  const Text("Deal of the Day",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const Spacer(),
                  TextButton(
                      onPressed: () {},
                      child: const Text(
                        "View all →",
                        style: TextStyle(color: Colors.white),
                      )),
                ],
              ),
            ),
//dynamic products
            const SizedBox(height: 20),
            const Text("All Products",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              final filtered = controller.products.where((product) {
                final title = product['name']?.toString().toLowerCase() ?? '';
                return title
                    .contains(controller.searchQuery.value.toLowerCase());
              }).toList();

              if (filtered.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(child: Text("No products found")),
                );
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final product = filtered[index];

                  return GestureDetector(
                    onTap: () {
                      Get.to(() => ProductDetailsScreen(), arguments: product);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 4)
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: buildProductImage(product["image"] ?? ""),
                            // child: Image.network(
                            //   "https://stylish-api-89my.onrender.com/uploads/${product["image"]}",
                            //   fit: BoxFit.cover,
                            //   loadingBuilder:
                            //       (context, child, loadingProgress) {
                            //     if (loadingProgress == null) return child;
                            //     return const Center(
                            //         child: CircularProgressIndicator());
                            //   },
                            //   errorBuilder: (context, error, stackTrace) {
                            //     return const Icon(Icons.image_not_supported);
                            //   },
                            // ),
                          ),
                          const SizedBox(height: 8),
                          Text(product["name"] ?? "",
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          Text("₹${product["price"]}"),
                          const SizedBox(height: 4),
                          Text("Category: ${product["category"] ?? ""}"),
                        ],
                      ),
                    ),
                  );
                },
              );
            })
            // StreamBuilder<QuerySnapshot>(
            //   stream:
            //       FirebaseFirestore.instance.collection('products').snapshots(),
            //   builder: (context, snapshot) {
            //     if (!snapshot.hasData) {
            //       return Center(
            //         child: CircularProgressIndicator(),
            //       );
            //     }

            //     final filtered = snapshot.data!.docs.where((doc) {
            //       final data = doc.data() as Map<String, dynamic>;

            //       final title = data['title']?.toString().toLowerCase() ?? '';
            //       return title.contains(controller.searchQuery.value);
            //     }).toList();
            //     if (filtered.isEmpty) {
            //       return const Padding(
            //         padding: EdgeInsets.symmetric(vertical: 20),
            //         child: Center(
            //           child: Text("No matching products found"),
            //         ),
            //       );
            //     }
            //     return GridView.builder(
            //       shrinkWrap: true,
            //       physics: NeverScrollableScrollPhysics(),
            //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //         crossAxisCount: 2,
            //         mainAxisSpacing: 16,
            //         crossAxisSpacing: 16,
            //         childAspectRatio: 0.7,
            //       ),
            //       itemCount: filtered.length,
            //       itemBuilder: (context, index) {
            //         //
            //         final doc = filtered[index];
            //         final data = doc.data() as Map<String, dynamic>;
            //         final product = {
            //           ...data,
            //           'id': doc.id,
            //         };

            //         Uint8List imageBytes = base64Decode(product['image']);
            //         Color? productColor;
            //         // try {
            //         //   productColor = Color(
            //         //       int.parse(product['color'].replaceAll("#", "0xFF")));
            //         // } catch (_) {
            //         //   productColor = Colors.grey;
            //         // }
            //         return GestureDetector(
            //           onTap: () {
            //             Get.to(() => ProductDetailsScreen(),
            //                 arguments: product);
            //           },
            //           child: Container(
            //             padding: const EdgeInsets.all(12),
            //             decoration: BoxDecoration(
            //               color: Colors.white,
            //               borderRadius: BorderRadius.circular(12),
            //               boxShadow: [
            //                 BoxShadow(color: Colors.black12, blurRadius: 4)
            //               ],
            //             ),
            //             child: Column(
            //               crossAxisAlignment: CrossAxisAlignment.start,
            //               children: [
            //                 Expanded(
            //                   child: Image.memory(
            //                     imageBytes,
            //                     fit: BoxFit.cover,
            //                     height: 100,
            //                     width: 150,
            //                   ),
            //                 ),
            //                 const SizedBox(height: 8),
            //                 Text(product["title"] ?? "",
            //                     style: const TextStyle(
            //                         fontWeight: FontWeight.w600)),
            //                 //
            //                 Text("₹${product["price"] ?? ""}"),

            //                 const SizedBox(
            //                   height: 4,
            //                 ),
            //                 Row(
            //                   children: [
            //                     Text("Size: ${product["size"] ?? ""}"),
            //                     const Spacer(),
            //                     Container(
            //                       width: 14,
            //                       height: 14,
            //                       decoration: BoxDecoration(
            //                           color: productColor,
            //                           shape: BoxShape.circle),
            //                     ),
            //                   ],
            //                 )
            //               ],
            //             ),
            //           ),
            //         );
            //       },
            //     );
            //   },
            //   //
            // ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Get.to(() => WishlistScreen());
          }
          if (index == 2) {
            Get.to(() => CartScreen());
          }
          if (index == 3) {
            Get.to(() => AccountScreen());
          }
        },
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: "Wishlist"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Account"),
        ],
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
