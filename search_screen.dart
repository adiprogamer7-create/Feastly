import 'package:flutter/material.dart';
import '../controllers/cart_controller.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class SearchScreen extends StatefulWidget {
  final CartController cart;
  const SearchScreen({super.key, required this.cart});
  @override State<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  @override Widget build(BuildContext context) {
    final results = foodItems.where((e) => e.name.toLowerCase().contains(query.toLowerCase()) || e.category.toLowerCase().contains(query.toLowerCase())).toList();
    return Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10), const Text('Find your favourite', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16), TextField autofocus: false, onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search food or category...'),
      ),
      const SizedBox(height: 16), Expanded(child: GridView.builder(itemCount: results.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, mainAxisExtent: 235),
        itemBuilder: (_, i) => FoodCard(item: results[i], onAdd: () => widget.cart.add(results[i]), onTap: () {}))),
      if (results.isEmpty) const Center(child: Text('No dishes found. Try another search.')),
    ]));
  }
}
