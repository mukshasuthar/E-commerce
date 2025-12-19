import 'dart:convert';
import 'package:http/http.dart' as http;

class SignupApi {
  final String baseUrl = "https://dummyjson.com/users/add";

  Future<bool> signup({
    required String username,
    required String password,
    required int age,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "firstName": username,
          "lastName": password,
          "age": age,
        }),
      );

      print("status: ${response.statusCode}");
      print("body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("signup error: $e");
      return false;
    }
  }
}
