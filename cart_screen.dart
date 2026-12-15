import 'package:flutter/material.dart';
import '../controllers/cart_controller.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  final CartController cart;
  const CartScreen({super.key, required this.cart});
  @override Widget build(BuildContext context) => AnimatedBuilder(animation: cart, builder: (_, __) {
    if (cart.items.isEmpty) return const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.shopping_bag_outlined, size: 70, color: AppTheme.orange),
      SizedBox(height: 14), Text('Your cart is waiting', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      Text('Add something delicious to get started.', style: TextStyle(color: Colors.grey)),
    ]));
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Your Cart', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16),
      ...cart.items.entries.map((entry) => Card(color: Colors.white, elevation: 0, child: ListTile(
        title: Text(entry.key.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('₹${entry.key.price} each'),
        leading: const CircleAvatar(backgroundColor: Color(0xFFFFE8D8), child: Icon(Icons.restaurant, color: AppTheme.orange)),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          IconButton(onPressed: () => cart.remove(entry.key), icon: const Icon(Icons.remove_circle_outline)),
          Text('${entry.value}', style: const TextStyle(fontWeight: FontWeight.bold)),
          IconButton(onPressed: () => cart.add(entry.key), icon: const Icon(Icons.add_circle, color: AppTheme.orange)),
        ]),
      ))),
      const SizedBox(height: 18),
      _price('Subtotal', cart.subtotal), _price('Delivery fee', cart.deliveryFee),
      const Divider(height: 25), _price('Total', cart.total, bold: true),
      const SizedBox(height: 18),
      SizedBox(height: 52, child: FilledButton(onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(
        title: const Text('Checkout preview'), content: const Text('This is a frontend demo. Connect a backend and payment provider to place real orders.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Got it'))],
      )), child: Text('Proceed to checkout  ·  ₹${cart.total}'))),
    ]);
  });
  static Widget _price(String label, int value, {bool bold = false}) => Padding(padding: const EdgeInsets.symmetric(vertical: 5), child: Row(children: [
    Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.normal)),
    const Spacer(), Text('₹$value', style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.normal, fontSize: bold ? 18 : 14)),
  ]));
}
