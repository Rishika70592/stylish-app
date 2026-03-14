import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static const String baseUrl = "https://stylish-api-89my.onrender.com";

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
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["product"];
    } else {
      throw Exception("Product not found");
    }
  }
}
