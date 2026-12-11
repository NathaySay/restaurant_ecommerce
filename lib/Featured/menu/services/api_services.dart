import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:balancika_demo/Featured/menu/models/menu_item.dart';

class ApiServices {
  static const defaultBaseUrl = 'http://192.168.123.123:8080/api/items-menu';

  ApiServices({this.baseUrl = defaultBaseUrl});

  final String baseUrl;

  Future<List<MenuItem>> fetchMenuItems() async {
    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 4);
      final request = await client.getUrl(Uri.parse(baseUrl));
      final response = await request.close();

      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final data = jsonDecode(body) as List<dynamic>;
        return data
            .map((json) => MenuItem.fromJson(json as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {
      // Fallback to local default menu items
    }

    return _fallbackItems;
  }

  static const List<MenuItem> _fallbackItems = [
    MenuItem(
      id: '1',
      name: 'Amok Trey',
      subtitle: 'Steamed fish curry in coconut milk',
      description:
          'Steamed fish curry in coconut milk with kroeung paste, gently cooked in banana leaves.',
      category: 'Soups',
      categoryId: 'soup',
      prices: 3.75,
      priceUsd: 3.75,
      priceKhr: 15000,
      imageUrl: 'assets/images/fish-amok.jpg',
      preparationTimes: 25,
      khmerName: 'អាម៉ុកត្រី',
    ),
    MenuItem(
      id: '2',
      name: 'Beef Lok Lak',
      subtitle: 'Wok-seared beef cubes in oyster sauce',
      description:
          'Wok-seared beef cubes marinated in oyster sauce and Kampot pepper with lime dip.',
      category: 'Grilled',
      categoryId: 'grill',
      prices: 5.00,
      priceUsd: 5.00,
      priceKhr: 20000,
      imageUrl: 'assets/images/beef-lok-lak.jpg',
      preparationTimes: 20,
      spicyLevels: 1,
      khmerName: 'ឡុកឡាក់សាច់គោ',
    ),
    MenuItem(
      id: '3',
      name: 'Bai Sach Chrouk',
      subtitle: 'Grilled pork over broken rice',
      description:
          'Thinly sliced pork marinated in garlic and coconut milk, grilled over charcoal.',
      category: 'Rice & Bowls',
      categoryId: 'rice',
      prices: 2.50,
      priceUsd: 2.50,
      priceKhr: 10000,
      imageUrl: 'assets/images/bai-sach-chrouk.jpg',
      preparationTimes: 15,
      khmerName: 'បាយសាច់ជ្រូក',
    ),
  ];
}
