import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool isLoading = true.obs;
  RxMap<String, dynamic> userData = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  void fetchUserData() async {
    isLoading.value = true;
    try {
      final user = _auth.currentUser;
      if (user != null) {
        final doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists && doc.data() != null) {
          userData.value = doc.data()!;
        } else {
          userData.value = {};
          Get.snackbar("Error", "User data not found.");
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch profile data");
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    await _auth.signOut();
    Get.offAllNamed('/login'); // Replace with your login route
  }

  void updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        await _firestore.collection('users').doc(user.uid).update({
          'name': name,
          'email': email,
          'phone': phone,
        });
        Get.back(); // Go back to ProfilePage
        fetchUserData(); // Refresh data
        Get.snackbar("Success", "Profile updated");
      } catch (e) {
        Get.snackbar("Error", "Failed to update profile");
      }
    }
  }
}
