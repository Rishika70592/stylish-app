import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:e_commerce_app/controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  EditProfileScreen({Key? key, required this.userData}) : super(key: key);

  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    controller.initialize(userData);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: const Color.fromARGB(255, 237, 47, 110),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Obx(() => TextField(
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  onChanged: (v) => controller.name.value = v,
                  controller: TextEditingController(text: controller.name.value)
                    ..selection = TextSelection.collapsed(
                        offset: controller.name.value.length),
                )),
            const SizedBox(height: 10),
            Obx(() => TextField(
                  decoration: const InputDecoration(labelText: 'Phone Number'),
                  keyboardType: TextInputType.phone,
                  onChanged: (v) => controller.phone.value = v,
                  controller:
                      TextEditingController(text: controller.phone.value)
                        ..selection = TextSelection.collapsed(
                            offset: controller.phone.value.length),
                )),
            const SizedBox(height: 20),
            const Text("Saved Addresses",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Obx(() {
              if (controller.addresses.isEmpty) {
                return const Text("No addresses added.");
              }
              return Column(
                children: controller.addresses
                    .map((addr) => ListTile(
                          title: Text(addr),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  controller.newAddressController.text = addr;
                                  controller.removeAddress(addr);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                onPressed: () => controller.removeAddress(addr),
                              )
                            ],
                          ),
                        ))
                    .toList(),
              );
            }),
            const SizedBox(height: 30),
            Obx(() => ElevatedButton(
                  onPressed:
                      controller.isSaving.value ? null : controller.saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 237, 47, 110),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: controller.isSaving.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Save Changes"),
                )),
          ],
        ),
      ),
    );
  }
}
