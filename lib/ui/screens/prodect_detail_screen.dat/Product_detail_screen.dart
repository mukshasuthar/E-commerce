import 'package:ecommerce/data/models/cart_item_model.dart';
import 'package:ecommerce/data/services/cart_services.dart/cart_add_service.dart';
// import 'package:ecommerce/data/services/cart_services.dart/cart_service.dart';
import 'package:ecommerce/ui/screens/bag/bag_data.dart';
import 'package:flutter/material.dart';
// import 'package:http/http.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/misc/favorite_circle_btn.dart';
import '../../../data/models/product_detail_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductDetailModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? selectedSize;
  String? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showShadow: false,
        title: widget.product.title,
        showBack: true,
        leftIcon: "assets/icons/Chevron.svg",
        showSearch: true,
        searchIcon: "assets/icons/baseline-search-24px.svg",
        onSearchTap: () {},
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 350,
              child: PageView(
                children: [
                  Image.network(widget.product.image, fit: BoxFit.cover),
                  Image.network(widget.product.image, fit: BoxFit.cover), 
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: _buildDropdown(
                      hint: "Size",
                      items: ["S", "M", "L"],
                      selectedValue: selectedSize,
                      onChanged: (val) {
                        setState(() => selectedSize = val);
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _buildDropdown(
                      hint: "Color",
                      items: ["Black", "Blue"],
                      selectedValue: selectedColor,
                      onChanged: (val) {
                        setState(() => selectedColor = val);
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(66, 149, 149, 149),
                          blurRadius: 10,
                          spreadRadius: 0.5,
                        ),
                      ],
                    ),
                    child: Expanded(child: FavoriteCircleBtn(svgPath: "assets/icons/inactive copy.svg"))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.brand,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    widget.product.title,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "\$${widget.product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          5,
                          (index) => Padding(
                            padding: const EdgeInsets.only(right: 2),
                            child: const Icon(
                              Icons.star,
                              size: 14,
                              color: Colors.amber,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text("(10)", style: TextStyle(color: Colors.grey)),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Text(
                    widget.product.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),
            
          ],
        ),
      ),
      
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: PrimaryButton(
          text: "ADD TO CART",
          onTap: () async {
            print("button pressed");

            final bool response = await CartService.addToCart(
              userId: 1,
              productId: widget.product.id,
              quantity: 1,
            );

            if (response) {
              final item = CartItem(
                id: widget.product.id,
                image: widget.product.image,
                title: widget.product.title,
                color: selectedColor ?? "Black",
                size: selectedSize ?? "M",
                price: widget.product.price,
                quantity: 1,
              );

              CartData.addItem(item);

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Added to Bag")));

              print("Product added to local cart");
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Add to cart failed")),
              );
              print("API failed");
            }
          },
        ),

      ),
    );
  }
  Widget _buildDropdown({
    required String hint,
    required List<String> items,
    required String? selectedValue,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Text(hint),
          value: selectedValue,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}



