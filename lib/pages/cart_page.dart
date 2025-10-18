import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';

class CartPage extends StatelessWidget {
  final List<Product> sampleProducts = [
    Product(id: 'p1', name: 'Sneaker A', price: 49.99),
    Product(id: 'p2', name: 'Sneaker B', price: 69.50),
    Product(id: 'p3', name: 'Sandal C', price: 29.0),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Shopping Cart')),
      body: Column(children: [
        Padding(
          padding: EdgeInsets.all(12),
          child: Text('Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: sampleProducts.length,
            itemBuilder: (_, i){
              final p = sampleProducts[i];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Container(width: 180, padding: EdgeInsets.all(8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Spacer(),
                    Text('\$${p.price.toStringAsFixed(2)}'),
                    SizedBox(height: 8),
                    ElevatedButton(onPressed: () => context.read<CartProvider>().add(p), child: Text('Add'))
                  ]),
                ),
              );
            }
          ),
        ),
        Divider(),
        Padding(padding: EdgeInsets.all(12), child: Text('Cart', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
        Expanded(
          child: cart.items.isEmpty ? Center(child: Text('Giỏ hàng trống')) :
          ListView.builder(itemCount: cart.items.length, itemBuilder: (_, i){
            final it = cart.items[i];
            return ListTile(
              title: Text(it.product.name),
              subtitle: Text('Unit: \$${it.product.price.toStringAsFixed(2)}'),
              leading: IconButton(icon: Icon(Icons.remove_circle_outline), onPressed: () => context.read<CartProvider>().changeQty(it.product.id, it.qty - 1)),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('x${it.qty}'),
                SizedBox(width: 8),
                IconButton(icon: Icon(Icons.add_circle_outline), onPressed: () => context.read<CartProvider>().changeQty(it.product.id, it.qty + 1)),
                IconButton(icon: Icon(Icons.delete_outline), onPressed: () => context.read<CartProvider>().remove(it.product.id)),
              ]),
            );
          }),
        ),
        Padding(
          padding: EdgeInsets.all(12),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total: \$${cart.total.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ElevatedButton(onPressed: cart.items.isEmpty ? null : () {
              // checkout mock
              showDialog(context: context, builder: (_) => AlertDialog(
                title: Text('Checkout'), content: Text('Tổng: \$${cart.total.toStringAsFixed(2)}'),
                actions: [TextButton(onPressed: (){ context.read<CartProvider>().clear(); Navigator.pop(context); }, child: Text('Confirm')), TextButton(onPressed: ()=> Navigator.pop(context), child: Text('Cancel'))],
              ));
            }, child: Text('Checkout'))
          ]),
        )
      ]),
    );
  }
}
