class AllProducts {
  List<Products>? products;
  int? total;
  int? skip;
  int? limit;

  AllProducts({this.products, this.total, this.skip, this.limit});

  AllProducts.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
    total = json['total'];
    skip = json['skip'];
    limit = json['limit'];
  }
}

class Products {
  int? id;
  String? title;
  double? price;
  double? discountPercentage;
  String? brand;
  List<String>? images;
  String? thumbnail;

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = (json['price'] as num?)?.toDouble();
    discountPercentage = (json['discountPercentage'] as num?)?.toDouble();
    brand = json['brand'];
    images = List<String>.from(json['images'] ?? []);
    thumbnail = json['thumbnail'];
  }
}