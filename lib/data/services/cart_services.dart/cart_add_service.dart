import 'dart:convert';
import 'package:http/http.dart' as http;

class CartService {
  static const String baseUrl = "https://dummyjson.com/carts/add";

  static Future<bool> addToCart({
    required int userId,
    required int productId,
    required int quantity,
  }) async {
    print("addtocart called");
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "userId": 1,
          "products": [ 
            {"id": productId, "quantity": quantity},
          ],
        }),
      );

      print("add cart status: ${response.statusCode}");
      print("add cart body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true; 
      } else {
        return false; 
      }
    } catch (e) {
      print("Add to cart error: $e");
      return false; 
    }
  }
}
