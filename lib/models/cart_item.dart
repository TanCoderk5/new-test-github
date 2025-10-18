import 'product.dart'; // ✅ import class Product

class CartItem {
  final Product product;
  int qty;

  CartItem({
    required this.product,
    this.qty = 1,
  });
}
