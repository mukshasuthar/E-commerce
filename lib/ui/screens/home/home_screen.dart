import 'package:ecommerce/data/models/all_prodects_model.dart';
import 'package:ecommerce/data/models/product_detail_model.dart';
// import 'package:ecommerce/data/services/abc';
import 'package:ecommerce/data/services/prodects_services/all_prodects_services.dart';
import 'package:ecommerce/ui/screens/prodect_detail_screen.dat/Product_detail_screen.dart';
// import 'package:ecommerce/ui/screens/prodect_detail_screen.dat/Product_detail_screen.dart';
import 'package:flutter/material.dart';
import '../../widgets/cards/category_card.dart';
import '../../widgets/misc/triple_banner_section.dart';
import '../../widgets/misc/top_banner.dart';
import '../../widgets/misc/middlebanner.dart';
// import '../../../data/services/all_prodects_services.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<SaleCardModel>> productData;

  @override
  void initState() {
    super.initState();
    productData = ProductService().fetchSaleCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopBanner(
              image: "assets/images/Big Banner.png",
              title: "Fashion\nsale",
              buttonText: "Check",
              onButtonTap: () {},
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "New",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'metropolis',
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "You’ve never seen it before!",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontFamily: 'metropolis',
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      '/all-products-list',
                    ),
                    child: const Text(
                      "View all",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'metropolis',
                        color: Color.fromRGBO(34, 34, 34, 1),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SizedBox(
                height: 300,
                child: FutureBuilder<List<SaleCardModel>>(
                  future: productData,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final list = snapshot.data!;

                    return ListView.separated(
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      scrollDirection: Axis.horizontal,
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final item = list[i];
                        return SizedBox(
                          width: 150,
                          child: SaleCard(
                            image: item.image,
                            title: item.title,
                            brand: item.brand,
                            discount: item.discount,
                            oldPrice: item.oldPrice,
                            newPrice: item.newPrice,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProductDetailScreen(
                                    product: ProductDetailModel(
                                      id: item.id,
                                      image: item.image,
                                      title: item.title,
                                      brand: item.brand,
                                      price: item.newPrice,
                                      description: item.discount,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            MiddleBanner(
              image: "assets/images/Small_banner.png",
              title: "Street clothes",
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Sale",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'metropolis',
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Super summer sale",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontFamily: 'metropolis',
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/all-products-list'),
                    child: const Text(
                      "View all",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'metropolis',
                        color: Color.fromRGBO(34, 34, 34, 1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SizedBox(
                height: 300,
                child: FutureBuilder<List<SaleCardModel>>(
                  future: productData,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final list = snapshot.data!;

                    return ListView.separated(
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      scrollDirection: Axis.horizontal,
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final item = list[i];
                        return SizedBox(
                          width: 150,
                          child: SaleCard(
                            image: item.image,
                            title: item.title,
                            brand: item.brand,
                            discount: item.discount,
                            oldPrice: item.oldPrice,
                            newPrice: item.newPrice,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProductDetailScreen(
                                    product: ProductDetailModel(
                                      id: item.id,
                                      image: item.image,
                                      title: item.title,
                                      brand: item.brand,
                                      price: item.newPrice,
                                      description: item.discount,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            TripleBannerSection(
              topImage: "assets/images/main.png",
              topText: "New collection",
              middleLeftText: "Summer\nsale",
              middleRightImage: "assets/images/image.png",
              bottomLeftImage: "assets/images/image (1).png",
              bottomLeftText: "Black",
            ),
          ],
        ),
      ),
    );
  }
}
