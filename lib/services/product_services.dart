import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ProductService {
  static const String baseUrl = "https://stylish-api-89my.onrender.com/v1";

  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(
      Uri.parse("$baseUrl/products"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["products"];
    } else {
      throw Exception("Failed to load products");
    }
  }

  static Future<dynamic> getProductById(String id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/products/$id"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["product"];
    } else {
      throw Exception("Product not found");
    }
  }

  static Future addProduct({
    required String name,
    required String price,
    required String size,
    required String color,
    required String description,
    required String category,
    required File imageFile,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token") ?? "";

    final bytes = await imageFile.readAsBytes();
    final base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

    final body = {
      "name": name,
      "price": price,
      "size": size,
      "color": color,
      "description": description,
      "category": category,
      "image": base64Image,
    };

    final response = await http.post(
      Uri.parse("$baseUrl/products"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );

    print("Response Body: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
          "Failed to add product. Status code: ${response.statusCode}");
    }
  }
}
