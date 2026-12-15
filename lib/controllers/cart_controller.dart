import 'package:flutter/foundation.dart';
import '../models/food_item.dart';

class CartController extends ChangeNotifier {
  final Map<FoodItem, int> _items = {};
  Map<FoodItem, int> get items => Map.unmodifiable(_items);
  int get count => _items.values.fold(0, (a, b) => a + b);
  int get subtotal => _items.entries.fold(0, (sum, e) => sum + e.key.price * e.value);
  int get deliveryFee => _items.isEmpty ? 0 : 30;
  int get total => subtotal + deliveryFee;

  void add(FoodItem item) { _items[item] = (_items[item] ?? 0) + 1; notifyListeners(); }
  void remove(FoodItem item) {
    final qty = _items[item] ?? 0;
    if (qty <= 1) { _items.remove(item); } else { _items[item] = qty - 1; }
    notifyListeners();
  }
  void clear() { _items.clear(); notifyListeners(); }
}
