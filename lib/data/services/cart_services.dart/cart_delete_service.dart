import 'package:http/http.dart' as http;

class DeleteCartService {
  final String baseUrl = "https://dummyjson.com/carts";

  Future<bool> deleteCartItem(int id) async {
    try {
      final response = await http.delete(Uri.parse("$baseUrl/$id"));

      print("delete status: ${response.statusCode}");
      print("delete body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 200) {
        return true;
      } else {
        print("Delete failed");
        return false;
      }
    } catch (e) {
      print("Delete Item Error: $e");
      return false;
    }
  }
}
