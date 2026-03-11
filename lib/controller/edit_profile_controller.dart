import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EditProfileController extends GetxController {
  RxString name = ''.obs;
  RxString phone = ''.obs;
  RxList<String> addresses = <String>[].obs;
  RxString selectedAddress = ''.obs;
  TextEditingController newAddressController = TextEditingController();
  RxBool isSaving = false.obs;

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  void initialize(Map<String, dynamic> userData) {
    name.value = userData['name'] ?? '';
    phone.value = userData['phone'] ?? '';
    addresses.value = (userData['addresses'] != null)
        ? List<String>.from(userData['addresses'])
        : <String>[];
  }

  void addAddress() {
    final newAddr = newAddressController.text.trim();
    if (newAddr.isEmpty) return;
    addresses.add(newAddr);
    newAddressController.clear();
  }

  void removeAddress(String addr) {
    addresses.remove(addr);
  }

  void saveProfile() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    isSaving.value = true;

    try {
      await _firestore.collection('users').doc(uid).update({
        'name': name.value,
        'phone': phone.value,
        'addresses': addresses.toList(),
      });

      Get.back(result: true); // Indicates successful save
    } catch (e) {
      Get.snackbar("Error", "Failed to update profile: $e");
    } finally {
      isSaving.value = false;
    }
  }
}
