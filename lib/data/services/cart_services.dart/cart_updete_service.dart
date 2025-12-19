import 'dart:convert';
import 'package:http/http.dart' as http;

class UpdateQuantityService {
  final String baseUrl = "https://dummyjson.com/carts";

  Future<bool> updateQuantity({
    required int cartId,
    required int productId,
    required int quantity,
  }) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/$cartId"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "merge": true,
          "products": [
            {"id": productId, "quantity": quantity},
          ],
        }),
      );
      print("update status: ${response.statusCode}");
      print("update body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print("Update quantity failed");
        return false;
      }
    } catch (e) {
      print("Update quantity error: $e");
      return false;
    }
  }
}
