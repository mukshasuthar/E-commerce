import 'package:flutter/material.dart';
import '../../../data/models/cart_item_model.dart';

class CartData {
  static final List<CartItem> cartItems = [];
  static final ValueNotifier<int> notifier = ValueNotifier(0);

  static void addItem(CartItem newItem) {
    final index = cartItems.indexWhere((e) => e.id == newItem.id);

    if (index != -1) {
      cartItems[index].quantity += newItem.quantity;
    } else {
      cartItems.add(newItem);
    }

    notifier.value++;
  }

  static void removeItem(int id) {
    cartItems.removeWhere((e) => e.id == id);
    notifier.value++;
  }

  static void updateQuantity(int id, int qty) {
    final index = cartItems.indexWhere((e) => e.id == id);
    if (index != -1) {
      cartItems[index].quantity = qty;
      notifier.value++;
    }
  }
}