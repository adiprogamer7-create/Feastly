class FoodItem {
  final String name, description, image, category;
  final int price, oldPrice, minutes;
  final double rating;

  const FoodItem({
    required this.name, required this.description, required this.image,
    required this.category, required this.price, required this.oldPrice,
    required this.minutes, required this.rating,
  });
}
