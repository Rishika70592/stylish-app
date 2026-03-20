import 'package:e_commerce_app/controller/profile_controller.dart';
import 'package:e_commerce_app/edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
        // final addresses =
        //     (data['addresses'] != null && data['addresses'] is List<dynamic>)
        //         ? List<String>.from(data['addresses'])
        //         : <String>[];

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
                  child: Text(" Phone: ${data['mobile'] ?? 'N/A'}",
                      style: const TextStyle(fontSize: 18))
                  // Text(" Phone: ${data['phone'] ?? 'N/A'}",
                  //     style: const TextStyle(fontSize: 18)),
                  ),
              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}
