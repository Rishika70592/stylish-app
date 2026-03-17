// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:e_commerce_app/product_detail.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SearchPage extends StatefulWidget {
//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   TextEditingController searchController = TextEditingController();
//   List<DocumentSnapshot> searchResults = [];
//   bool isLoading = false;

//   void performSearch(String query) async {
//     setState(() {
//       isLoading = true;
//     });

//     String lowercaseQuery = query.toLowerCase();

//     QuerySnapshot snapshot =
//         await FirebaseFirestore.instance.collection('products').get();

//     List<DocumentSnapshot> allProducts = snapshot.docs;

//     List<DocumentSnapshot> filtered = allProducts.where((doc) {
//       final data = doc.data() as Map<String, dynamic>;
//       final title = (data['title'] ?? '').toString().toLowerCase();
//       return title.contains(lowercaseQuery);
//     }).toList();

//     setState(() {
//       searchResults = filtered;
//       isLoading = false;
//     });
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: TextField(
//           controller: searchController,
//           onChanged: (value) {
//             performSearch(value);
//           },
//           decoration: InputDecoration(
//             hintText: "Search products...",
//             prefixIcon: Icon(Icons.search),
//             filled: true,
//             fillColor: Colors.grey[200],
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none),
//           ),
//         ),
//         backgroundColor: Colors.white,
//         iconTheme: IconThemeData(color: Colors.black),
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())
//           : searchResults.isEmpty
//               ? Center(child: Text("No matching products found"))
//               : Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: GridView.builder(
//                     itemCount: searchResults.length,
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       mainAxisSpacing: 16,
//                       crossAxisSpacing: 16,
//                       childAspectRatio: 0.7,
//                     ),
//                     itemBuilder: (context, index) {
//                       final product =
//                           searchResults[index].data() as Map<String, dynamic>;
//                       Uint8List imageBytes =
//                           base64Decode(product['image'] ?? '');
//                       Color productColor;
//                       try {
//                         productColor = Color(int.parse(
//                             product['color'].replaceAll("#", "0xFF")));
//                       } catch (_) {
//                         productColor = Colors.grey;
//                       }

//                       return GestureDetector(
//                         onTap: () {
//                           Get.to(() => ProductDetailsScreen(),
//                               arguments: product);
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(color: Colors.black12, blurRadius: 4)
//                             ],
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Expanded(
//                                 child: Image.memory(
//                                   imageBytes,
//                                   fit: BoxFit.cover,
//                                   height: 100,
//                                   width: 150,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(product["title"] ?? "",
//                                   style: const TextStyle(
//                                       fontWeight: FontWeight.w600)),
//                               Text("₹${product["price"] ?? ""}"),
//                               const SizedBox(height: 4),
//                               Row(
//                                 children: [
//                                   Text("Size: ${product["size"] ?? ""}"),
//                                   Spacer(),
//                                   Container(
//                                     width: 14,
//                                     height: 14,
//                                     decoration: BoxDecoration(
//                                       color: productColor,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/product_services.dart';
import 'product_detail.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController();
  List<dynamic> allProducts = [];
  List<dynamic> searchResults = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    setState(() => isLoading = true);
    try {
      allProducts = await ProductService.getProducts();
      searchResults = allProducts;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch products");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void performSearch(String query) {
    final lowerQuery = query.toLowerCase();
    final filtered = allProducts.where((p) {
      final title = (p['name'] ?? '').toString().toLowerCase();
      return title.contains(lowerQuery);
    }).toList();

    setState(() => searchResults = filtered);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: searchController,
          onChanged: performSearch,
          decoration: InputDecoration(
            hintText: "Search products...",
            prefixIcon: Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none),
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : searchResults.isEmpty
              ? Center(child: Text("No matching products found"))
              : Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: GridView.builder(
                    itemCount: searchResults.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final product = searchResults[index];
                      final imageUrl =
                          "https://stylish-api-89my.onrender.com/uploads/${product['image']}";

                      Color productColor;
                      try {
                        productColor = product['color'] != null
                            ? Color(int.parse(
                                product['color'].replaceAll("#", "0xFF")))
                            : Colors.grey;
                      } catch (_) {
                        productColor = Colors.grey;
                      }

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
                              BoxShadow(color: Colors.black12, blurRadius: 4)
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(product["name"] ?? "",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              Text("₹${product["price"] ?? ""}"),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text("Size: ${product["size"] ?? ""}"),
                                  const Spacer(),
                                  Container(
                                    width: 14,
                                    height: 14,
                                    decoration: BoxDecoration(
                                      color: productColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
