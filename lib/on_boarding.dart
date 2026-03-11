import 'package:e_commerce_app/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  var currentPage = 0.obs;
  final pageController = PageController();

  final List<Map<String, String>> pages = [
    {
      "image": "assets/image copy.png",
      "title": "Choose Products",
      "subtitle":
          "Explore a wide range of stylish products and pick what suits you best from our curated collection",
    },
    {
      "image": "assets/image copy 2.png",
      "title": "Make Payment easily",
      "subtitle":
          "Enjoy a smooth and secure payment experience with multiple options tailored for your convenience",
    },
    {
      "image": "assets/image copy 3.png",
      "title": "Get your order",
      "subtitle":
          "Relax while we deliver your favourite products quickly and safetly , right to your doorstep",
    }
  ];

  void nextPage() {
    if (currentPage.value == pages.length - 1) {
      Get.offAll(LoginPage());
    } else {
      pageController.nextPage(
          duration: Duration(milliseconds: 300), curve: Curves.easeIn);
    }
  }

  void onPageChanged(int index) => currentPage.value = index;

  void skip() {
    Get.off(LoginPage());
  }
}

class OnBoarding extends StatelessWidget {
  final OnBoardingController controller = Get.put(OnBoardingController());

  final List<Map<String, String>> pages = [
    {
      "image": "assets/image copy.png",
      "title": "Choose Products",
      "subtitle":
          "Explore a wide range of stylish products and pick what suits you best from our curated collection",
    },
    {
      "image": "assets/image copy 2.png",
      "title": "Make Payment easily",
      "subtitle":
          "Enjoy a smooth and secure payment experience with multiple options tailored for your convenience",
    },
    {
      "image": "assets/image copy 3.png",
      "title": "Get your order",
      "subtitle":
          "Relax while we deliver your favourite products quickly and safetly , right to your doorstep",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Obx(() {
      return Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                  onPressed: controller.skip,
                  child: Text(
                    "skip",
                    style: TextStyle(color: Colors.grey),
                  )),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemCount: controller.pages.length,
                itemBuilder: (context, index) {
                  final data = controller.pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(data['image']!, height: 250),
                      SizedBox(height: 24),
                      Text(
                        data['title']!,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        data['subtitle']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(pages.length, (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: controller.currentPage.value == index
                                  ? Colors.pink
                                  : Colors.grey),
                        );
                      })),
                  GestureDetector(
                    onTap: () {
                      if (controller.currentPage.value == pages.length - 1) {
                        Get.off(LoginPage());
                      } else {
                        controller.nextPage();
                      }
                    },
                    child: Text(
                      controller.currentPage.value == pages.length - 1
                          ? "Get Starded"
                          : "next",
                      style: TextStyle(color: Colors.pinkAccent, fontSize: 16),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    }));
  }
}
