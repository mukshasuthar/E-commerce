import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/models/cart_item_model.dart';
import 'package:ecommerce/data/services/cart_services.dart/cart_delete_service.dart';
import 'package:ecommerce/data/services/cart_services.dart/cart_updete_service.dart';

class BagItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onDelete;
  final ValueChanged<int> onQuantityChanged;

  const BagItemCard({
    super.key,
    required this.item,
    required this.onDelete,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),
            child: Image.network(
              item.image,
              width: 104,
              height: 115,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          final success = await DeleteCartService()
                              .deleteCartItem(item.id);

                          if (success) {
                            onDelete();
                          }
                        },
                        child: const Icon(Icons.delete, color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Color: ${item.color}   Size: ${item.size}",
                    style: const TextStyle(fontSize: 13),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          if (item.quantity > 1) {
                            final newQty = item.quantity - 1;
                            final success = await UpdateQuantityService()
                                .updateQuantity(
                                  cartId: item.id,
                                  productId: item.id,
                                  quantity: newQty,
                                );

                            if (success) {
                              onQuantityChanged(newQty);
                            }
                          }
                        },
                        child: _btn('assets/icons/icon.svg'),
                      ), 
                      const SizedBox(width: 10),

                      Text(
                        item.quantity.toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(width: 10),

                      GestureDetector(
                        onTap: () async {
                          final newQty = item.quantity + 1;
                          final success = await UpdateQuantityService()
                              .updateQuantity(
                                cartId: item.id,
                                productId: item.id,
                                quantity: newQty,
                              );

                          if (success) {
                            onQuantityChanged(newQty);
                          }
                        },
                        child: _btn('assets/icons/icon copy.svg'),
                      ),

                      const Spacer(),

                      Text(
                        "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _btn(String asset) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(asset, width: 24, height: 24),
    );
  }
}