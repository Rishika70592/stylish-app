import 'package:e_commerce_app/add_adress_screen.dart';
import 'package:e_commerce_app/cart_screen.dart';
import 'package:e_commerce_app/login_page.dart';
//import 'package:e_commerce_app/product_add.dart';
import 'package:e_commerce_app/seller_screen.dart';
import 'package:e_commerce_app/wishlist_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'profile_page.dart';

class AccountScreenController extends GetxController {
  final RxList<String> addresses = <String>[].obs;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchAddresses();
  }

  Future<void> fetchAddresses() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (doc.exists) {
      final data = doc.data();
      if (data != null && data['addresses'] != null) {
        addresses.value = List<String>.from(data['addresses']);
      } else {
        addresses.clear();
      }
    }
  }
}

class AccountScreen extends StatelessWidget {
  final AccountScreenController controller = Get.put(AccountScreenController());
  final LoginController authcontroller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Account"),
        backgroundColor: Color.fromARGB(255, 237, 47, 110),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 237, 47, 110),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero)),
                  onPressed: () {
                    Get.to(() => CartScreen());
                  },
                  child: Text(
                    "Cart",
                    style: TextStyle(color: Colors.white),
                  )),
              SizedBox(
                width: 10,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 237, 47, 110),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero)),
                  onPressed: () {
                    Get.to(() => WishlistScreen());
                  },
                  child: Text(
                    "Wishlist",
                    style: TextStyle(color: Colors.white),
                  )),
            ]),
            SizedBox(
              height: 30,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Account Setting",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.person,
                color: Colors.blueAccent,
              ),
              trailing: IconButton(
                  icon: Icon(Icons.chevron_right),
                  onPressed: () {
                    Get.to(() => ProfilePage());
                  }),
              title: Text("Profile"),
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Colors.blueAccent,
              ),
              trailing: IconButton(
                  icon: Icon(Icons.chevron_right),
                  onPressed: () {
                    Get.defaultDialog(
                        title: "Confirm Logout",
                        middleText: "Are you sure you want to Logout?",
                        textCancel: "No",
                        textConfirm: "Yes",
                        confirmTextColor: Colors.white,
                        buttonColor: Color.fromARGB(255, 237, 47, 110),
                        onConfirm: () {
                          authcontroller.Logout();
                          Get.back();
                        });
                  }),
              title: Text("Logout"),
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Colors.blueAccent,
              ),
              trailing: IconButton(
                  icon: Icon(Icons.chevron_right),
                  onPressed: () {
                    Get.to(() => SellerWelcomePage());
                  }),
              title: Text("Add Product"),
            ),
            ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.blueAccent,
              ),
              title: Text("Address"),
              trailing: IconButton(
                icon: Icon(Icons.chevron_right),
                onPressed: () async {
                  await Get.to(() => AddAddressScreen(
                        addresses: controller.addresses,
                      ));
                  await controller.fetchAddresses();
                },
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.delete,
                color: Colors.blueAccent,
              ),
              title: Text("Delete Account"),
              trailing: IconButton(
                icon: Icon(Icons.chevron_right),
                onPressed: () {
                  Get.defaultDialog(
                      title: "Confirm Deletion",
                      middleText:
                          "Are you sure you want to delete your account? This action cannot be undone",
                      textCancel: "No",
                      textConfirm: "Yes",
                      confirmTextColor: Colors.white,
                      buttonColor: Color.fromARGB(255, 237, 47, 110),
                      onConfirm: () {
                        authcontroller.deleteAccount();
                        Get.back();
                      });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
