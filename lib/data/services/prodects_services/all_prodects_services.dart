import 'dart:convert';
import 'package:ecommerce/data/models/all_prodects_api_model.dart';
import 'package:ecommerce/data/models/all_prodects_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  static const String url = "https://dummyjson.com/products";

  Future<List<SaleCardModel>> fetchSaleCards() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);

      final allProducts = AllProducts.fromJson(jsonBody);

      return allProducts.products!
          .map((product) => SaleCardModel.fromProduct(product))
          .toList();
    } else {
      throw Exception("Failed products");
    }
  }
}
