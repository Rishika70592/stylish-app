import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/user_service.dart';

class EditProfileController extends GetxController {
  RxString name = ''.obs;
  RxString phone = ''.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  RxBool isSaving = false.obs;

  String? token;

  void initialize(Map<String, dynamic> userData, String? authToken) {
    name.value = userData['name'] ?? '';
    phone.value = userData['phone'] ?? '';
    nameController.text = name.value;
    phoneController.text = phone.value;
    token = authToken;
  }

  Future<void> saveProfile() async {
    if (token == null) {
      Get.snackbar("Error", "Token not found");
      return;
    }

    isSaving.value = true;

    try {
      final success = await UserService.updateProfile(
        token: token!,
        name: nameController.text.trim(),
        mobile: phoneController.text.trim(),
      );

      if (success) {
        Get.back(result: true);
        Get.snackbar("Success", "Profile updated successfully");
      } else {
        Get.snackbar("Error", "Failed to update profile");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update profile: $e");
    } finally {
      isSaving.value = false;
    }
  }
}
