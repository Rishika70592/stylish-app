// import 'dart:io';
// import 'package:e_commerce_app/services/product_services.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';

// class ProductController extends GetxController {
//   final nameController = TextEditingController();
//   final priceController = TextEditingController();
//   final sizeController = TextEditingController();
//   final colorController = TextEditingController();
//   final descriptionController = TextEditingController();

//   final selectcategory = ''.obs;
//   var imageFile = Rx<File?>(null);

//   final formKey = GlobalKey<FormState>();

//   Future<void> pickImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);

//     if (picked != null) {
//       imageFile.value = File(picked.path);
//     }
//   }

//   Future<void> saveProduct() async {
//     if (!formKey.currentState!.validate()) return;

//     if (imageFile.value == null) {
//       Get.snackbar("Error", "Please select image");
//       return;
//     }

//     try {
//       await ProductService.addProduct(
//         name: nameController.text.trim(),
//         price: priceController.text.trim(),
//         size: sizeController.text.trim(),
//         color: colorController.text.trim(),
//         description: descriptionController.text.trim(),
//         category: selectcategory.value,
//         imageFile: imageFile.value!,
//       );

//       Get.back();
//       Get.snackbar("Success", "Product added");
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     }
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/product_services.dart';
import 'package:image_picker/image_picker.dart';

class ProductController extends GetxController {
  var imageFile = Rx<File?>(null);
  var selectcategory = ''.obs;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final sizeController = TextEditingController();
  final colorController = TextEditingController();
  final descriptionController = TextEditingController();

  final picker = ImagePicker();

  // Pick image
  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imageFile.value = File(pickedFile.path);
    }
  }

  // Save product
  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) return;
    if (imageFile.value == null) {
      Get.snackbar("Error", "Please select an image");
      return;
    }
    if (selectcategory.value.isEmpty) {
      Get.snackbar("Error", "Please select a category");
      return;
    }

    try {
      await ProductService.addProduct(
        name: nameController.text,
        price: priceController.text,
        size: sizeController.text,
        color: colorController.text,
        description: descriptionController.text,
        category: selectcategory.value,
        imageFile: imageFile.value!,
      );

      Get.snackbar("Success", "Product added successfully");
      // Clear form
      nameController.clear();
      priceController.clear();
      sizeController.clear();
      colorController.clear();
      descriptionController.clear();
      selectcategory.value = '';
      imageFile.value = null;
    } catch (e) {
      Get.snackbar("Error", e.toString());
      print("Product add error: $e");
    }
  }
}
