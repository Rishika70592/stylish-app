import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'account_screen.dart';

class AddAddressScreen extends StatefulWidget {
  final List<String> addresses;

  AddAddressScreen({required this.addresses});

  @override
  _AddAddressScreenState createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  late List<String> addresses;
  final TextEditingController addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    addresses = List.from(widget.addresses);
  }

  Future<void> _addAddress() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final newAddress = addressController.text.trim();

    if (uid == null || newAddress.isEmpty) {
      Get.snackbar("Error", "Please enter a valid address");
      return;
    }

    try {
      final userDoc = FirebaseFirestore.instance.collection('users').doc(uid);

      await userDoc.set({
        "addresses": FieldValue.arrayUnion([newAddress])
      }, SetOptions(merge: true));

      setState(() {
        addresses.add(newAddress);
      });
      addressController.clear();

      Get.find<AccountScreenController>().fetchAddresses();

      Get.snackbar("Success", "Address added successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to add address: $e");
    }
  }

  Future<void> _deleteAddress(int index) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final addressToRemove = addresses[index];

    try {
      final userDoc = FirebaseFirestore.instance.collection('users').doc(uid);

      await userDoc.update({
        'addresses': FieldValue.arrayRemove([addressToRemove])
      });

      setState(() {
        addresses.removeAt(index);
      });

      Get.find<AccountScreenController>().fetchAddresses();

      Get.snackbar("Success", "Address removed");
    } catch (e) {
      Get.snackbar("Error", "Failed to remove address: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Addresses"),
        backgroundColor: Color.fromARGB(255, 237, 47, 110),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: addressController,
              decoration: InputDecoration(
                labelText: "Enter new address",
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _addAddress,
              icon: Icon(Icons.save),
              label: Text("Save Address"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14),
                minimumSize: Size(double.infinity, 40),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: addresses.isEmpty
                  ? Center(child: Text("No addresses available."))
                  : ListView.separated(
                      itemCount: addresses.length,
                      separatorBuilder: (_, __) => Divider(),
                      itemBuilder: (context, index) {
                        final address = addresses[index];
                        return ListTile(
                          leading: Icon(Icons.location_on, color: Colors.pink),
                          title: Text(address),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () {
                              Get.defaultDialog(
                                title: "Delete Address",
                                middleText:
                                    "Are you sure you want to delete this address?",
                                textConfirm: "Yes",
                                textCancel: "No",
                                onConfirm: () {
                                  _deleteAddress(index);
                                  Get.back();
                                },
                                onCancel: () {},
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
