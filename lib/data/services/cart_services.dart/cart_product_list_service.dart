import 'dart:convert';
import 'package:http/http.dart' as http;

class AllProductsService {
  static Future<Map<String, dynamic>> fetchProducts({
    required int limit,
    required int skip,
  }) async {
    final url = Uri.parse(
      'https://dummyjson.com/products?limit=$limit&skip=$skip',
    );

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
