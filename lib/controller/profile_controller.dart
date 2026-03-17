import 'package:get/get.dart';
import '../services/user_service.dart';

class ProfileController extends GetxController {
  var isLoading = true.obs;
  var userData = <String, dynamic>{}.obs;
  String? token; // store JWT token here

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    if (token == null) {
      userData.value = {};
      return;
    }

    isLoading.value = true;
    try {
      final data = await UserService.getProfile(token!);
      userData.value = data;
    } catch (e) {
      Get.snackbar("Error", "Failed to load user data");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile(String name, String mobile) async {
    if (token == null) return;

    isLoading.value = true;
    try {
      final success = await UserService.updateProfile(
        token: token!,
        name: name,
        mobile: mobile,
      );

      if (success) {
        Get.snackbar("Success", "Profile updated");
        fetchUserData();
      } else {
        Get.snackbar("Error", "Failed to update profile");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update profile");
    } finally {
      isLoading.value = false;
    }
  }
}
