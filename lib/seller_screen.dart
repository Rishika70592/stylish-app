import 'package:e_commerce_app/product_add.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SellerWelcomePage extends StatelessWidget {
  final Color primaryColor = Color(0xFF2C2B6C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.storefront,
                    color: Color.fromARGB(255, 237, 47, 110),
                    size: 40,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Welcome, Seller!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 237, 47, 110),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              Text(
                'Why Join Stylist?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 24),
              _buildBenefitItem(
                icon: Icons.check_circle_outline,
                text: "Reach Millions of Customers",
              ),
              _buildBenefitItem(
                icon: Icons.check_circle_outline,
                text: "Easy Product Management",
              ),
              _buildBenefitItem(
                icon: Icons.check_circle_outline,
                text: "Fast Payments and Payouts",
              ),
              _buildBenefitItem(
                icon: Icons.check_circle_outline,
                text: "24/7 Seller Support",
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 237, 47, 110),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onPressed: () {
                    Get.to(() => AddProductPage());
                  },
                  child: Text(
                    "Start Selling Now",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Center(
                child: Text(
                  "Thank you",
                  style: TextStyle(
                    color: primaryColor.withOpacity(0.7),
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitItem({required IconData icon, required String text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 26),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: primaryColor.withOpacity(0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
