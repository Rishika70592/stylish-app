// import 'package:e_commerce_app/controller/product_add_controller.dart';

// import 'package:flutter/material.dart';

// import 'package:get/get.dart';

// class AddProductPage extends StatelessWidget {
//   final List<String> categoryList = [
//     'Mens',
//     'Womens',
//     'Kids',
//     'Fashion',
//     'Beauty'
//   ];
//   final ProductController controller = Get.put(ProductController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Add Product"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//             key: controller.formKey,
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Obx(
//                     () => GestureDetector(
//                         onTap: controller.pickImage,
//                         child: controller.imageFile.value == null
//                             ? Container(
//                                 height: 150,
//                                 width: double.infinity,
//                                 color: Colors.grey,
//                                 child: Icon(
//                                   Icons.add_a_photo,
//                                   size: 50,
//                                 ),
//                               )
//                             : Image.file(
//                                 controller.imageFile.value!,
//                                 height: 150,
//                                 width: double.infinity,
//                                 fit: BoxFit.cover,
//                               )),
//                   ),
//                   DropdownButtonFormField<String>(
//                     value: controller.selectcategory.value.isEmpty
//                         ? null
//                         : controller.selectcategory.value,
//                     hint: Text("Select Category"),
//                     items: categoryList.map((category) {
//                       return DropdownMenuItem<String>(
//                         value: category,
//                         child: Text(category),
//                       );
//                     }).toList(),
//                     onChanged: (value) {
//                       controller.selectcategory.value = value!;
//                     },
//                     validator: (val) => val == null || val.isEmpty
//                         ? "Please select a category"
//                         : null,
//                   ),
//                   SizedBox(
//                     height: 20,
//                   ),
//                   TextFormField(
//                     controller: controller.nameController,
//                     decoration: InputDecoration(labelText: 'name'),
//                     validator: (val) => val!.isEmpty ? "Enter name" : null,
//                   ),
//                   TextFormField(
//                     controller: controller.priceController,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(labelText: 'Price'),
//                     validator: (val) => val!.isEmpty ? "Enter price" : null,
//                   ),
//                   TextFormField(
//                     controller: controller.sizeController,
//                     decoration: InputDecoration(labelText: 'Size'),
//                     validator: (val) => val!.isEmpty ? "Enter Size" : null,
//                   ),
//                   TextFormField(
//                     controller: controller.colorController,
//                     decoration: InputDecoration(labelText: 'Color'),
//                     validator: (val) => val!.isEmpty ? "Enter color" : null,
//                   ),
//                   TextFormField(
//                     controller: controller.descriptionController,
//                     decoration: InputDecoration(labelText: 'Description'),
//                     maxLines: 3,
//                     validator: (val) =>
//                         val!.isEmpty ? "Enter description" : null,
//                   ),
//                   SizedBox(
//                     height: 20,
//                   ),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                             backgroundColor: Color.fromARGB(255, 237, 47, 110),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.zero)),
//                         onPressed: () {
//                           print("Save button product");
//                           controller.saveProduct();
//                         },
//                         child: Text(
//                           "Save Product",
//                           style: TextStyle(color: Colors.white),
//                         )),
//                   )
//                 ],
//               ),
//             )),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/product_add_controller.dart';

class AddProductPage extends StatelessWidget {
  final List<String> categoryList = [
    'Mens',
    'Womens',
    'Kids',
    'Fashion',
    'Beauty'
  ];

  // Initialize controller
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Product"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Image picker
                Obx(
                  () => GestureDetector(
                    onTap: controller.pickImage,
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      color: Colors.grey[300],
                      child: controller.imageFile.value == null
                          ? Icon(Icons.add_a_photo, size: 50)
                          : Image.file(
                              controller.imageFile.value!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // Category dropdown
                Obx(
                  () => DropdownButtonFormField<String>(
                    value: controller.selectcategory.value.isEmpty
                        ? null
                        : controller.selectcategory.value,
                    hint: Text("Select Category"),
                    items: categoryList.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectcategory.value = value!;
                    },
                    validator: (val) =>
                        val == null || val.isEmpty ? "Select category" : null,
                  ),
                ),
                SizedBox(height: 16),

                // Name
                TextFormField(
                  controller: controller.nameController,
                  decoration: InputDecoration(labelText: 'Product Name'),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter name" : null,
                ),
                SizedBox(height: 10),

                // Price
                TextFormField(
                  controller: controller.priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Price'),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter price" : null,
                ),
                SizedBox(height: 10),

                // Size
                TextFormField(
                  controller: controller.sizeController,
                  decoration: InputDecoration(labelText: 'Size'),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter size" : null,
                ),
                SizedBox(height: 10),

                // Color
                TextFormField(
                  controller: controller.colorController,
                  decoration: InputDecoration(labelText: 'Color'),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter color" : null,
                ),
                SizedBox(height: 10),

                // Description
                TextFormField(
                  controller: controller.descriptionController,
                  decoration: InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter description" : null,
                ),
                SizedBox(height: 20),

                // Save button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.saveProduct();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 237, 47, 110),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Text(
                      "Save Product",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
