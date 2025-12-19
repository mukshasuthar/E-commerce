import 'dart:convert';
import 'package:http/http.dart' as http;

class GetCartByUserService {
  final String baseUrl = "https://dummyjson.com/carts/";

  Future<bool> getCartByUser(int userId) async {
    print("getCartByUser called");

    try {
      final response = await http.get(
        Uri.parse("$baseUrl/$userId"),
        headers: {"Content-Type": "application/json",},
      );

      print("get cart status: ${response.statusCode}");
      print("get cart body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print("Total carts: ${data['total']}");

        return true;
      } else {
        print("Get cart failed");
        return false;
      }
    } catch (e) {
      print("Get cart error: $e");
      return false;
    }
  }
}
