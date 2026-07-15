import 'dart:convert';
import 'dart:io';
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
    var request = http.MultipartRequest(
      "POST",
      Uri.parse("$baseUrl/products/add"),
    );

    request.fields["name"] = name;
    request.fields["price"] = price;
    request.fields["size"] = size;
    request.fields["color"] = color;
    request.fields["description"] = description;
    request.fields["category"] = category;

    request.files.add(
      await http.MultipartFile.fromPath(
        "image",
        imageFile.path,
      ),
    );

    var response = await request.send();

    if (response.statusCode == 200 || response.statusCode == 201) {
      final responseData = await response.stream.bytesToString();
      return jsonDecode(responseData);
    } else {
      throw Exception("Failed to add product");
    }
  }
}
