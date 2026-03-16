import 'dart:io';
import 'package:e_commerce_app/services/product_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProductController extends GetxController {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final sizeController = TextEditingController();
  final colorController = TextEditingController();
  final descriptionController = TextEditingController();

  final selectcategory = ''.obs;
  var imageFile = Rx<File?>(null);

  final formKey = GlobalKey<FormState>();

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      imageFile.value = File(picked.path);
    }
  }

  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) return;

    if (imageFile.value == null) {
      Get.snackbar("Error", "Please select image");
      return;
    }

    try {
      await ProductService.addProduct(
        name: nameController.text.trim(),
        price: priceController.text.trim(),
        size: sizeController.text.trim(),
        color: colorController.text.trim(),
        description: descriptionController.text.trim(),
        category: selectcategory.value,
        imageFile: imageFile.value!,
      );

      Get.back();
      Get.snackbar("Success", "Product added");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
