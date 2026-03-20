import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/product_services.dart';
import 'package:image_picker/image_picker.dart';

class ProductController extends GetxController {
  var imageFile = Rx<File?>(null);
  var selectCategory = ''.obs;
  var isLoading = false.obs;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final sizeController = TextEditingController();
  final colorController = TextEditingController();
  final descriptionController = TextEditingController();

  final picker = ImagePicker();

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imageFile.value = File(pickedFile.path);
    }
  }

  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) return;

    if (imageFile.value == null) {
      Get.snackbar("Error", "Please select an image");
      return;
    }

    if (selectCategory.value.isEmpty) {
      Get.snackbar("Error", "Please select a category");
      return;
    }

    isLoading.value = true;

    try {
      await ProductService.addProduct(
        name: nameController.text.trim(),
        price: priceController.text.trim(),
        size: sizeController.text.trim(),
        color: colorController.text.trim(),
        description: descriptionController.text.trim(),
        category: selectCategory.value,
        imageFile: imageFile.value!,
      );

      Get.snackbar("Success", "Product added successfully");

      nameController.clear();
      priceController.clear();
      sizeController.clear();
      colorController.clear();
      descriptionController.clear();
      selectCategory.value = '';
      imageFile.value = null;
    } catch (e) {
      Get.snackbar("Error", "Failed to add product");
      print("Product add error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
