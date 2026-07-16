import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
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
  final selectcategory = ''.obs;
  var base64Image = ''.obs;
  //var imageFile = Rx<File?>(null);

  final picker = ImagePicker();

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final file = File(picked.path);
      final bytes = await file.readAsBytes();
      base64Image.value = base64Encode(bytes);
      imageFile.value = file;
    }
  }

  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar('Error', 'Please fill all fields and pick an image');
      return;
    }
    final docRef = FirebaseFirestore.instance
        .collection('products')
        .doc(); // Step 1: Create doc reference
    final String docId = docRef.id; // Step 2: Get the generated ID
    List<String> sizes = sizeController.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (base64Image.value.isEmpty) {
      Get.snackbar('Error', 'Please pick an image');
      return;
    }
    try {
      await FirebaseFirestore.instance.collection('products').add({
        'id': docId,
        'title': nameController.text.trim(),
        'price': int.tryParse(priceController.text.trim()) ?? 0,
        'size': sizes,
        'color': colorController.text.trim(),
        'description': descriptionController.text.trim(),
        'category': selectcategory.value,
        'image': base64Image.value,
        'rating': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });
      await FirebaseInAppMessaging.instance
          .triggerEvent("product added to successfully");
      Get.back();
      Get.snackbar('Success', 'Product added');
    } catch (e) {
      print("Firebase error : $e");
      Get.snackbar("error", "Failed to add product");
    }
  }
}
