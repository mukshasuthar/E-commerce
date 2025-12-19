import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static Future<Map<String, dynamic>> searchProducts(String query) async {
    if (query.isEmpty) {
      return {"success": false, "data": []};
    }

    final url = Uri.parse('https://dummyjson.com/products/search?q=$query');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        return {"success": true, "data": decoded['products']};
      } else {
        return {"success": false, "data": []};
      }
    } catch (e) {
      return {"success": false, "data": []};
    }
  }
}