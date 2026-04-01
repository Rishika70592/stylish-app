import 'package:e_commerce_app/controller/account_controller.dart';
import 'package:e_commerce_app/controller/cart_controller.dart';

import 'package:e_commerce_app/controller/review_controller.dart';
import 'package:e_commerce_app/controller/wishlist_controller.dart';
import 'package:e_commerce_app/home_page.dart';

import 'package:e_commerce_app/login_page.dart';
import 'package:e_commerce_app/sign_up_page.dart';
import 'package:e_commerce_app/splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'dart:ui';

import 'package:upgrader/upgrader.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  Get.put(CartController());
  Get.put(WishlistController());

  Get.put(ReviewController());

  Get.put(VisibleAccountController());
  Get.put(AccountController());
  runApp(Ecommerce());
}

class Ecommerce extends StatelessWidget {
  Ecommerce({super.key});
  final LoginController authController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme:
          ThemeData(scaffoldBackgroundColor: Colors.white, useMaterial3: true),
      builder: (context, child) {
        return UpgradeAlert(
          upgrader: Upgrader(
            debugDisplayAlways: false,
            debugLogging: true,
            //canDismissDialog: false,
          ),
          child: child ?? SizedBox(),
        );
      },
      home: Obx(() {
        if (authController.user == null &&
            FirebaseAuth.instance.currentUser == null) {
          return SplashScreen();
        } else {
          return HomePage();
        }
      }),
    );
  }
}
