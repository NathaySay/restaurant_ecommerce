import 'package:balancika_demo/Featured/ECommerce/core/format.dart';

class MenuItemModel {
  final String id;
  final String name;
  final String category;
  final String? categoryId;
  final String description;

  /// The API's original price value, in USD.
  final double price;
  final String imageUrl;
  final bool available;
  final String ingredients;
  final int preparationTime;
  final double weightGrams;
  final String? tag;
  final double rating;
  final int reviewCount;

  const MenuItemModel({
    required this.id,
    required this.name,
    required this.category,
    this.categoryId,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.available = true,
    this.ingredients = '',
    this.preparationTime = 0,
    this.weightGrams = 0.0,
    this.tag,
    this.rating = 4.8,
    this.reviewCount = 0,
  });

  int get priceKhr => usdToRiel(price);

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    final dynamic rawIngredients = json['ingredients'];
    final dynamic rawUsdPrice =
        json['priceUsd'] ?? json['price'] ?? json['prices'];
    final double priceUsd = rawUsdPrice != null
        ? _numberValue(rawUsdPrice)
        : _numberValue(json['priceKhr']) / rielPerUsd;

    return MenuItemModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      name: _stringValue(json['name']),
      category: _stringValue(json['category']),
      categoryId: json['categoryId'] == null
          ? null
          : _stringValue(json['categoryId']),
      description: _stringValue(json['description']),
      price: priceUsd,
      imageUrl: _stringValue(json['imageUrl'] ?? json['image']),
      available: json['available'] is bool ? json['available'] as bool : true,
      ingredients: rawIngredients is List
          ? rawIngredients.map((dynamic value) => value.toString()).join(', ')
          : _stringValue(rawIngredients),
      preparationTime: _numberValue(
        json['preparationTime'] ?? json['preparationTimes'],
      ).toInt(),
      weightGrams: _numberValue(json['weightGrams'] ?? json['weightGram']),
      tag: json['tag'] == null ? null : _stringValue(json['tag']),
      rating: _numberValue(json['rating'], fallback: 4.8),
      reviewCount: _numberValue(json['reviewCount'] ?? json['reviewsCount'])
          .toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    if (categoryId != null) 'categoryId': categoryId,
    'description': description,
    'price': price,
    'priceUsd': price,
    'priceKhr': priceKhr,
    'imageUrl': imageUrl,
    'available': available,
    'ingredients': ingredients,
    'preparationTime': preparationTime,
    'weightGrams': weightGrams,
    if (tag != null) 'tag': tag,
    'rating': rating,
    'reviewCount': reviewCount,
  };

  static String _stringValue(dynamic value) => value?.toString() ?? '';

  static double _numberValue(dynamic value, {double fallback = 0}) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
