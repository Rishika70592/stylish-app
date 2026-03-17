import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/address_controller.dart';

class AddAddressScreen extends StatelessWidget {
  final AddressController controller = Get.put(AddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Addresses"),
        backgroundColor: Color.fromARGB(255, 237, 47, 110),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Form to add new address
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.nameController,
                    decoration: InputDecoration(labelText: 'Name'),
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter name' : null,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: controller.streetController,
                    decoration: InputDecoration(labelText: 'Street'),
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter street' : null,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: controller.cityController,
                    decoration: InputDecoration(labelText: 'City'),
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter city' : null,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: controller.stateController,
                    decoration: InputDecoration(labelText: 'State'),
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter state' : null,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: controller.pincodeController,
                    decoration: InputDecoration(labelText: 'Pincode'),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter pincode' : null,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: controller.phoneController,
                    decoration: InputDecoration(labelText: 'Phone'),
                    keyboardType: TextInputType.phone,
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Enter phone' : null,
                  ),
                  SizedBox(height: 16),
                  Obx(
                    () => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : controller.addAddress,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                        ),
                        child: controller.isLoading.value
                            ? CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text("Save Address"),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // List of addresses
            Expanded(
              child: Obx(
                () => controller.isLoading.value && controller.addresses.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: controller.addresses.isEmpty
                            ? Center(child: Text("No addresses available."))
                            : ListView.separated(
                                itemCount: controller.addresses.length,
                                separatorBuilder: (_, __) => Divider(),
                                itemBuilder: (context, index) {
                                  final addr = controller.addresses[index];
                                  return ListTile(
                                    leading: Icon(Icons.location_on,
                                        color: Colors.pink),
                                    title: Text(
                                        "${addr['street']}, ${addr['city']}, ${addr['state']}"),
                                    subtitle: Text(
                                        "${addr['name']} - ${addr['phone']}"),
                                    trailing: IconButton(
                                      icon:
                                          Icon(Icons.delete, color: Colors.red),
                                      onPressed: () async {
                                        // Deleting not implemented in service yet
                                        Get.snackbar("Info",
                                            "Deletion requires backend API support");
                                      },
                                    ),
                                  );
                                },
                              ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
