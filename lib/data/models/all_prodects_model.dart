import 'package:ecommerce/data/models/all_prodects_api_model.dart';

class SaleCardModel {
  final int id;
  final String image;
  final String title;
  final String brand;
  final String discount;
  final double oldPrice;
  final double newPrice;

  SaleCardModel({
    required this.id,
    required this.image,
    required this.title,
    required this.brand,
    required this.discount,
    required this.oldPrice,
    required this.newPrice,
  });

  factory SaleCardModel.fromProduct(Products product) {
    double price = product.price ?? 0;
    double discountValue = product.discountPercentage ?? 0;
    double finalPrice = price - (price * discountValue / 100);

    return SaleCardModel(
      id: product.id ?? 0,
      image: product.thumbnail ?? product.images?.first ?? "",
      title: product.title ?? "",
      brand: product.brand ?? "",
      discount: "${discountValue.toStringAsFixed(0)}%",
      oldPrice: price,
      newPrice: finalPrice,
    );
  }
}
