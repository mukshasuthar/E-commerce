import 'package:ecommerce/data/models/product_detail_model.dart';
import 'package:ecommerce/ui/screens/prodect_detail_screen.dat/Product_detail_screen.dart';
import 'package:ecommerce/ui/widgets/cards/category_card.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/data/services/search_services/search_services.dart';
import 'package:ecommerce/ui/widgets/misc/custom_appbar.dart';
import 'package:ecommerce/ui/widgets/misc/category_item_tile.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  bool isLoading = false;
  List products = [];
  String query = "";

  Future<void> searchProducts(String value) async {
    query = value;

    if (value.isEmpty) {
      setState(() {
        products = [];
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    final response = await ProductService.searchProducts(value);

    if (response['success'] == true) {
      setState(() {
        products = response['data'];
      });
    } else {
      setState(() {
        products = [];
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showBack: true,
        showShadow: true,
        title: "Search",
        showSearch: false,
        leftIcon: "assets/icons/Chevron.svg",
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: searchProducts,
                decoration: const InputDecoration(
                  hintText: "Search products...",
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : query.isEmpty
                  ? ListView(
                      children: const [
                        Padding(
                          padding: EdgeInsets.only(
                            left: 10,
                            bottom: 10,
                            top: 80,
                          ),
                          child: Text(
                            "Choose category",
                            style: TextStyle(
                              color: Color.fromRGBO(155, 155, 155, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'metropolis',
                            ),
                          ),
                        ),
                        CategoryItemTile(text: "Tops"),
                        CategoryItemTile(text: "Shirts & Blouses"),
                        CategoryItemTile(text: "Cardigans & Sweaters"),
                        CategoryItemTile(text: "Knitwear"),
                        CategoryItemTile(text: "Blazers"),
                        CategoryItemTile(text: "Outerwear"),
                        CategoryItemTile(text: "Pants"),
                        CategoryItemTile(text: "Jeans"),
                        CategoryItemTile(text: "Shorts"),
                        CategoryItemTile(text: "Skirts"),
                        CategoryItemTile(text: "Dresses"),
                      ],
                    )
                  : products.isEmpty
                  ? const Center(
                      child: Text(
                        "No search result found",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(10),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.62,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return SaleCard(
                          image: product['thumbnail'],
                          title: product['title'],
                          brand: product['brand'] ?? 'Brand',
                          discount: "${product['discountPercentage']}%",
                          oldPrice: product['price'],
                          newPrice: product['price'],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(
                                  product: ProductDetailModel(
                                    id: product['id'],
                                    image: product['thumbnail'],
                                    title: product['title'] ?? '',
                                    brand: product['brand'] ?? 'Brand',
                                    price: product['price'],
                                    description:
                                        product['description'] ??
                                        'No description available',
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
  