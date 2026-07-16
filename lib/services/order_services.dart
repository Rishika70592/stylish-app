import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class OrderService {
  static const String baseUrl = "http://15.135.213.170:5000/v1/products";

  static Future placeOrder(String addressId, String paymentMethod) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.post(
      Uri.parse("$baseUrl/orders"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      body:
          jsonEncode({"addressId": addressId, "paymentMethod": paymentMethod}),
    );

    return jsonDecode(response.body);
  }
}
