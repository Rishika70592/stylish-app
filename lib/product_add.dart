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
                    value: controller.selectCategory.value.isEmpty
                        ? null
                        : controller.selectCategory.value,
                    hint: Text("Select Category"),
                    items: categoryList.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectCategory.value = value!;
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
