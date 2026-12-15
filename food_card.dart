import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../theme/app_theme.dart';

class FoodCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onAdd, onTap;
  const FoodCard({super.key, required this.item, required this.onAdd, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Stack(fit: StackFit.expand, children: [
          Image.network(item.image, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: const Color(0xFFFFE6D6), child: const Icon(Icons.restaurant, size: 42))),
          Positioned(top: 10, right: 10, child: CircleAvatar(
            radius: 16, backgroundColor: Colors.white.withOpacity(.95),
            child: const Icon(Icons.favorite_border, size: 18, color: AppTheme.orange))),
        ])),
        Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          const SizedBox(height: 5),
          Text('★ ${item.rating}  ·  ${item.minutes} min', style: const TextStyle(color: Color(0xFF85766F), fontSize: 11)),
          const SizedBox(height: 9),
          Row(children: [
            Text('₹${item.price}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
            const Spacer(),
            SizedBox(height: 32, child: FilledButton(
              onPressed: onAdd, style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12)),
              child: const Text('ADD +', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)))),
          ]),
        ])),
      ]),
    ),
  );
}
