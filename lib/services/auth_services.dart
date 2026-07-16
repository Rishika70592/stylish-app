import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "https://stylish-api-89my.onrender.com/v1/auth";

  // REGISTER
  static Future register(String name, String username, String email,
      String password, String phone) async {
    var response = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "username": username,
        "email": email,
        "password": password,
        "phone_no": phone
      }),
    );

    return jsonDecode(response.body);
  }

  // LOGIN
  static Future loginUser(String email, String password) async {
    var response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }
}
