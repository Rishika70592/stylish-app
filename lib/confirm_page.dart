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

class ConfirmPage extends StatelessWidget {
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
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/image copy 4.png',
                      height: 150,
                      width: 150,
                    ),
                    Positioned(
                      top: 50,
                      right: 40,
                      child: Image.asset(
                        'assets/image copy 5.png',
                        height: 50,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Text(
                "Success",
                style: TextStyle(fontSize: 25),
              ),
              SizedBox(
                height: 20,
              ),
              Text("You account has been",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
              Text(
                " Login successfully",
                style: TextStyle(fontSize: 12, color: Colors.grey),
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
                      "Get Started",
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
