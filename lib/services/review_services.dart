import 'dart:convert';
import 'package:http/http.dart' as http;

class ReviewService {
  static const String baseUrl =
      "https://stylish-api-89my.onrender.com/v1/reviews";

  static Future<Map<String, dynamic>> getReviews(String productId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/$productId"),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Error: ${response.body}");
      }
    } catch (e) {
      throw Exception("Network error: $e");
    }
  }

  static Future<void> addReview(
    String productId,
    String name,
    String comment,
    int rating,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/add"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "productId": productId,
          "name": name,
          "rating": rating,
          "comment": comment,
        }),
      );

      if (response.statusCode != 201) {
        throw Exception("Failed: ${response.body}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
