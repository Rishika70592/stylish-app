import 'dart:async';

import 'package:e_commerce_app/on_boarding.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 4), () {
      Get.off(() => OnBoarding());
    });

    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Row(
          children: [
            Image.asset(
              'assets/image.png',
              height: 85,
              width: 130,
            ),
            Text(
              "Stylish",
              style: TextStyle(
                  color: Color.fromARGB(255, 237, 47, 110),
                  fontSize: 45,
                  fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    ));
  }

  static void remove() {}

  static void preserve({required WidgetsBinding widgetsBinding}) {}
}
