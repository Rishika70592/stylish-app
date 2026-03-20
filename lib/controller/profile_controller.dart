import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/user_service.dart';

class ProfileController extends GetxController {
  var isLoading = true.obs;
  var userData = <String, dynamic>{}.obs;
  String? token;

  @override
  void onInit() {
    super.onInit();
    loadToken();
    fetchUserData();
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString("token");
    print("Loaded token: $token");
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    isLoading.value = true;

    if (token == null) {
      userData.value = {};
      isLoading.value = false;
      return;
    }

    try {
      final data = await UserService.getProfile(token!);

      if (data.isEmpty) {
        userData.value = {};
      } else {
        userData.value = data;
      }
    } catch (e) {
      userData.value = {};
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
