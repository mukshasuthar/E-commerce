import 'package:ecommerce/data/models/product_detail_model.dart';
import 'package:ecommerce/data/services/cart_services.dart/cart_product_list_service.dart';
import 'package:ecommerce/ui/screens/prodect_detail_screen.dat/Product_detail_screen.dart';
import 'package:ecommerce/ui/widgets/cards/category_card.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/ui/widgets/misc/custom_appbar.dart';
import 'package:ecommerce/ui/widgets/misc/title_widget.dart';

class AllProductsListScreen extends StatefulWidget {
  const AllProductsListScreen({super.key});

  @override
  State<AllProductsListScreen> createState() => _AllProductsListScreenState();
}

class _AllProductsListScreenState extends State<AllProductsListScreen> {
  final ScrollController _scrollController = ScrollController();

  List products = [];
  bool isLoading = false;

  int limit = 10;
  int skip = 0;

  @override
  void initState() {
    super.initState();
    fetchMoreProducts();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
              _scrollController.position.maxScrollExtent &&
          !isLoading) {
        fetchMoreProducts();
      }
    });
  }

  Future<void> fetchMoreProducts() async {
    setState(() {
      isLoading = true;
    });

    final response = await AllProductsService.fetchProducts(
      limit: limit,
      skip: skip,
    );
    if (response['success'] == true) {
      setState(() {
        products.addAll(response['data']);
        skip += limit;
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
        showShadow: true,
        title: "Categories",
        showBack: true,
        showSearch: true,
        searchIcon: "assets/icons/baseline-search-24px.svg",
        leftIcon: "assets/icons/Chevron.svg",
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: "All Products"),

          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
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
                                  description: product['description'] ?? 'No description available',
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                if (isLoading)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 20),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
