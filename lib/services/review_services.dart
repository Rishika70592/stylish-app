import 'dart:convert';
import 'package:http/http.dart' as http;

class ReviewService {
  static const String baseUrl = "https://stylish-api-89my.onrender.com";

  static Future<Map<String, dynamic>> getReviews(String productId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/reviews/$productId"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load reviews");
    }
  }
}
