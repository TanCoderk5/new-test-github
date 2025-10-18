import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  double get total => _items.values.fold(0.0, (p, e) => p + e.product.price * e.qty);

  void add(Product p) {
    if (_items.containsKey(p.id)) {
      _items[p.id]!.qty += 1;
    } else {
      _items[p.id] = CartItem(product: p, qty: 1);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  void changeQty(String productId, int qty) {
    if (_items.containsKey(productId)) {
      _items[productId]!.qty = qty;
      if (qty <= 0) _items.remove(productId);
      notifyListeners();
    }
  }
}
