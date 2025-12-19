import 'package:ecommerce/ui/screens/bag/bag_data.dart';
import '../../../data/services/cart_services.dart/cart_get_service.dart';
import 'package:flutter/material.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/misc/bagItem_card.dart';
import '../../widgets/inputs/promocode_field.dart';
import '../../widgets/misc/title_widget.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends State<BagScreen> {
  double totalAmount = 0;
  final TextEditingController promoC = TextEditingController();

  @override
  void initState() {
    super.initState();

    _calculateTotal();

    _getCartByUser();

    CartData.notifier.addListener(() {
      setState(() {
        _calculateTotal();
      });
    });
  }

  void _getCartByUser() async {
    final success = await GetCartByUserService().getCartByUser(5);

    print("Get cart API success: $success");
  }


  void _calculateTotal() {
    totalAmount = CartData.cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showBack: false,
        showSearch: true,
        leftIcon: "assets/icons/Chevron.svg",
        searchIcon: "assets/icons/baseline-search-24px.svg",
      ),
      backgroundColor: const Color.fromRGBO(249, 249, 249, 1),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'My Bag'),
              const SizedBox(height: 12),

              Expanded(
                child: CartData.cartItems.isEmpty
                    ? const Center(
                        child: Text(
                          "Cart is empty",
                          style: TextStyle(
                            fontFamily: 'metropolis',
                            color: Colors.grey,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: CartData.cartItems.length,
                        separatorBuilder: (_,_) => const SizedBox(height: 10),
                        itemBuilder: (context, i) {
                          final item = CartData.cartItems[i];

                          return BagItemCard(
                            key: ValueKey(item.id),
                            item: item,
                            onQuantityChanged: (qty) {
                              item.quantity = qty;
                              _calculateTotal();
                              CartData.notifier.value++;
                            },
                            onDelete: () {
                              CartData.removeItem(item.id);
                              _calculateTotal();
                            },
                          );
                        },
                      ),
              ),

              const SizedBox(height: 16),

              Center(
                child: PromoCodeField(controller: promoC, onSubmit: () {}),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total amount:",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(155, 155, 155, 1),
                    ),
                  ),
                  Text(
                    "\$${totalAmount.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(34, 34, 34, 1),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              PrimaryButton(text: "CHECK OUT", onTap: () {}),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}