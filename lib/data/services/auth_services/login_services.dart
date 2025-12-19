import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginApi {
  Future<Map<String, dynamic>?> login({
    required String username,
    required String password,
  }) async {
    try {
      final String url = "https://dummyjson.com/auth/login";

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      print("username: ${username}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("login success: $data");
        print("success: $data");

        return data;
      } else {
        print("login failed: ${response.body}");
        return null;
      }
    } catch (e) {
      print("login error: $e");
      return null;
    }
  }
}
