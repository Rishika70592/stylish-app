import 'package:e_commerce_app/login_page.dart';
import 'package:e_commerce_app/on_boarding.dart';
import 'package:e_commerce_app/splash_screen.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  final deviceStorage = GetStorage();
  @override
  void onReady() {
    SplashScreen.remove();
    screenRedirect();
  }

  screenRedirect() async {
//local storage
    deviceStorage.writeIfNull('isFirsttime', true);
    deviceStorage.read('isFirsttime') != true
        ? Get.offAll(() => LoginPage())
        : Get.offAll(() => OnBoarding());
  }

  Future<void> logout() async {}
}
