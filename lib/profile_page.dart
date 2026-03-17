import 'package:e_commerce_app/controller/profile_controller.dart';
import 'package:e_commerce_app/edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// class ProfileController extends GetxController {
//   var isLoading = true.obs;
//   var userData = <String, dynamic>{}.obs;

//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchUserData();
//   }

//   Future<void> fetchUserData() async {
//     isLoading.value = true;
//     try {
//       final user = _auth.currentUser;
//       if (user != null) {
//         final doc = await _firestore.collection('users').doc(user.uid).get();
//         if (doc.exists && doc.data() != null) {
//           userData.value = doc.data()!;
//         } else {
//           userData.value = {};
//           Get.snackbar("Error", "User data not found.");
//         }
//       } else {
//         userData.value = {};
//         Get.snackbar("Error", "No user logged in.");
//       }
//     } catch (e) {
//       Get.snackbar("Error", "Failed to load user data");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }

class ProfilePage extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: const Color.fromARGB(255, 237, 47, 110),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Get.to(() => EditProfileScreen(
                    userData: controller.userData,
                  ));
              if (result == true) {
                controller.fetchUserData();
              }
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.userData.isEmpty) {
          return const Center(child: Text("No user data found."));
        }

        final data = controller.userData;
        final addresses =
            (data['addresses'] != null && data['addresses'] is List<dynamic>)
                ? List<String>.from(data['addresses'])
                : <String>[];

        return Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(
                    'assets/image copy 6.png',
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Card(
                shadowColor: Colors.blue.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 8,
                child: Text(" Name: ${data['name'] ?? 'N/A'}",
                    style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              Card(
                shadowColor: Colors.blue.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 8,
                child: Text(" Email: ${data['email'] ?? 'N/A'}",
                    style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              Card(
                shadowColor: Colors.blue.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 8,
                child: Text(" Phone: ${data['phone'] ?? 'N/A'}",
                    style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              const Text(" Addresses:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              addresses.isEmpty
                  ? const Text("No addresses added.")
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: addresses
                          .map((addr) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        color: Colors.grey),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        addr,
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                              ))
                          .toList(),
                    ),
            ],
          ),
        );
      }),
    );
  }
}
