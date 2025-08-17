import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartService {
  final ValueNotifier<List<CartItem>> items = ValueNotifier([]);

  void add(Product product) {
    final list = items.value;
    final idx = list.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      list[idx].quantity += 1;
    } else {
      list.add(CartItem(product: product));
    }
    items.value = List.from(list);
  }

  void remove(Product product) {
    final list = items.value.where((c) => c.product.id != product.id).toList();
    items.value = list;
  }

  void updateQuantity(Product product, int qty) {
    final list = items.value;
    final idx = list.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      list[idx].quantity = qty;
      if (qty <= 0) list.removeAt(idx);
    }
    items.value = List.from(list);
  }

  double get total => items.value.fold(0.0, (s, c) => s + c.product.price * c.quantity);
}

final cartService = CartService();
