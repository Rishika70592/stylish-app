import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/address_services.dart';

class AddressController extends GetxController {
  var isLoading = false.obs;
  var addresses = <Map<String, dynamic>>[].obs;

  final formKey = GlobalKey<FormState>();
  final addressController = TextEditingController();
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pincodeController = TextEditingController();
  final phoneController = TextEditingController();
  final nameController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchAddresses();
  }

  Future<void> fetchAddresses() async {
    try {
      isLoading.value = true;
      final data = await AddressService.getAddresses();
      addresses.value =
          List<Map<String, dynamic>>.from(data['addresses'] ?? []);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch addresses");
      print("Address fetch error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addAddress() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      final response = await AddressService.addAddress(
        nameController.text,
        streetController.text,
        cityController.text,
        stateController.text,
        pincodeController.text,
        phoneController.text,
      );

      if (response['success'] == true) {
        Get.snackbar("Success", "Address added successfully");
        // Clear inputs
        nameController.clear();
        streetController.clear();
        cityController.clear();
        stateController.clear();
        pincodeController.clear();
        phoneController.clear();
        fetchAddresses();
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to add address");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to add address");
      print("Add address error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
