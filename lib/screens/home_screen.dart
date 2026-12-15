import 'package:flutter/material.dart';
import '../controllers/cart_controller.dart';
import '../data/food_data.dart';
import '../models/food_item.dart';
import '../theme/app_theme.dart';
import '../widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  final CartController cart;
  final VoidCallback onSearch;
  const HomeScreen({super.key, required this.cart, required this.onSearch});
  @override State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  String category = 'All';
  final categories = ['All', 'Pizza', 'Burgers', 'Indian', 'Chinese', 'Healthy'];

  void details(FoodItem item) => showModalBottomSheet(
    context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
    builder: (_) => Container(
      padding: const EdgeInsets.all(22),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      child: SafeArea(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.network(item.image, height: 190, width: double.infinity, fit: BoxFit.cover)),
        const SizedBox(height: 16),
        Text(item.name, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
        Text('★ ${item.rating}  ·  ${item.minutes} min delivery', style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 8), Text(item.description),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: FilledButton(onPressed: () { widget.cart.add(item); Navigator.pop(context); },
          child: Text('Add to cart  ·  ₹${item.price}'))),
      ])),
    ));

  @override Widget build(BuildContext context) {
    final filtered = category == 'All' ? foodItems : foodItems.where((e) => e.category == category).toList();
    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth > 700;
      return CustomScrollView(slivers: [
        SliverPadding(padding: EdgeInsets.symmetric(horizontal: wide ? 34 : 20, vertical: 16),
          sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.location_on, color: AppTheme.orange),
              const SizedBox(width: 8),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('DELIVERING TO', style: TextStyle(fontSize: 10, color: Colors.grey, letterSpacing: 1)),
                Text('NSUT, Dwarka', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              ]),
              const Spacer(),
              IconButton(onPressed: () {}, icon: const CircleAvatar(backgroundColor: Color(0xFFFFE8D8), child: Icon(Icons.person_outline, color: AppTheme.orange))),
            ]),
            const SizedBox(height: 14),
            InkWell(onTap: widget.onSearch, child: IgnorePointer(child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search dishes, cuisines...')))),
            const SizedBox(height: 20),
            Container(height: wide ? 220 : 178, width: double.infinity, padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=1200'), fit: BoxFit.cover)),
              child: Container(alignment: Alignment.centerLeft, child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('Freshly cooked.\nDelivered fast.', style: TextStyle(color: Colors.white, fontSize: 28, height: 1.08, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8), const Text('Good food, right to your doorstep.', style: TextStyle(color: Colors.white)),
                const SizedBox(height: 13), FilledButton(onPressed: widget.onSearch, child: const Text('Order now  →')),
              ])),
            ),
            const SizedBox(height: 24),
            const Text('Explore categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            SizedBox(height: 84, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final c = categories[i];
                final emojis = {'All':'✨','Pizza':'🍕','Burgers':'🍔','Indian':'🍛','Chinese':'🍜','Healthy':'🥗'};
                return GestureDetector(onTap: () => setState(() => category = c), child: Column(children: [
                  CircleAvatar(radius: 25, backgroundColor: category == c ? AppTheme.orange : const Color(0xFFFFE8D8),
                    child: Text(emojis[c]!, style: const TextStyle(fontSize: 23))),
                  const SizedBox(height: 5), Text(c, style: TextStyle(fontSize: 11, fontWeight: category == c ? FontWeight.bold : FontWeight.normal)),
                ]));
              })),
            const SizedBox(height: 16),
            Row(children: [const Text('Popular near you', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), const Spacer(),
              Text('${filtered.length} items', style: const TextStyle(color: Colors.grey, fontSize: 12))]),
          ]))),
        SliverPadding(padding: EdgeInsets.symmetric(horizontal: wide ? 34 : 20), sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate((_, i) => FoodCard(item: filtered[i], onAdd: () => widget.cart.add(filtered[i]), onTap: () => details(filtered[i])), childCount: filtered.length),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: wide ? 3 : 2, mainAxisSpacing: 14, crossAxisSpacing: 12, mainAxisExtent: 235))),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ]);
    });
  }
}
