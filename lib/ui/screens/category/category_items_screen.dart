import 'package:flutter/material.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/misc/category_tabs.dart';
import '../../widgets/misc/sales_banner.dart';
import '../../widgets/misc/category_widget.dart';
import '../../screens/category/search_page.dart';
class CategoryItemsScreen extends StatefulWidget {
  const CategoryItemsScreen({super.key,});

  @override
  State<CategoryItemsScreen> createState() => _CategoryItemsScreenState();
}

class _CategoryItemsScreenState extends State<CategoryItemsScreen> {
  int selectedTab = 0;
  final List<String> tabs = ["Women", "Men", "Kids"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showShadow: true,
        title: "Categories",
        showBack: false,
        showSearch: true,
        searchIcon: "assets/icons/baseline-search-24px.svg",
        leftIcon: "assets/icons/Chevron.svg",
        onSearchTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SearchPage()),
          );
        },
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategoryTabs(
                tabs: tabs,
                selectedIndex: selectedTab,
                onTap: (i) {
                  setState(() {
                    selectedTab = i;
                  });
                },
              ),
              const SizedBox(height: 10),
              const SummerSalesBanner(),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: const [
                    CategoryCard(
                      title: "New",
                      image: "assets/images/image1.png",
                    ),
                    CategoryCard(
                      title: "Clothes",
                      image: "assets/images/image2.png",
                    ),
                    CategoryCard(
                      title: "Shoes",
                      image: "assets/images/image3.png",
                    ),
                    CategoryCard(
                      title: "Accessories",
                      image: "assets/images/image4.png",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
