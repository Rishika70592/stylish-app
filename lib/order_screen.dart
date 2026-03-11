import 'package:e_commerce_app/home_page.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ConfirmPageController extends GetxController {
  void StartShopping() {
    Get.to(HomePage());
  }

  void back() {
    Get.back();
  }
}

class OrderConfirmPage extends StatelessWidget {
  final ConfirmPageController controller = Get.put(ConfirmPageController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  'assets/image copy 15.png',
                  height: 250,
                  width: 350,
                ),
              ),
              SizedBox(
                height: 40,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 237, 47, 110),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero)),
                    onPressed: controller.StartShopping,
                    child: Text(
                      "Continue Shopping",
                      style: TextStyle(color: Colors.white),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
