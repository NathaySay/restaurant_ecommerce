import 'menu_item.dart';

class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.priceUsd,
    required this.categoryId,
    required this.image,
    required this.rating,
    required this.reviewCount,
    this.tag,
    required this.prepMinutes,
    required this.calories,
    required this.ingredients,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final double? priceUsd;
  final String categoryId;
  final String image;
  final double rating;
  final int reviewCount;
  final String? tag;
  final int prepMinutes;
  final int calories;
  final List<String> ingredients;

  factory Dish.fromMenuItem(MenuItemModel item) {
    final String normalizedCategory = _categoryId(
      item.categoryId ?? item.category,
    );
    final String safeId = item.id.trim().isEmpty
        ? item.name.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        : item.id;

    return Dish(
      id: safeId,
      name: item.name,
      description: item.description,
      price: item.priceKhr,
      priceUsd: item.price,
      categoryId: normalizedCategory,
      image: item.imageUrl,
      rating: item.rating,
      reviewCount: item.reviewCount,
      tag: item.tag,
      prepMinutes: item.preparationTime,
      calories: 0,
      ingredients: item.ingredients
          .split(',')
          .map((String ingredient) => ingredient.trim())
          .where((String ingredient) => ingredient.isNotEmpty)
          .toList(growable: false),
    );
  }

  static String _categoryId(String value) {
    final String normalized = value.trim().toLowerCase();
    const Map<String, String> aliases = <String, String>{
      'rice & bowls': 'rice',
      'rice and bowls': 'rice',
      'grilled': 'grill',
      'soups': 'soup',
      'veggies': 'veggie',
      'vegetables': 'veggie',
      'beverages': 'drinks',
      'desserts': 'sweets',
    };
    return aliases[normalized] ?? normalized.replaceAll(' ', '-');
  }
}
