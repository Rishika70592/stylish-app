import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  static const String baseUrl = "https://stylish-api-89my.onrender.com/v1";

  static Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/user/profile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    print("Token in controller: $token");
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch profile");
    }
  }

  static Future<bool> updateProfile({
    required String token,
    required String name,
    required String mobile,
  }) async {
    final response = await http.put(
      Uri.parse("$baseUrl/user/profile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"name": name, "mobile": mobile}),
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
