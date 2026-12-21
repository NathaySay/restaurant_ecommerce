import 'menu_item.dart';
import 'dish.dart';

class CartItemModel {
  final MenuItemModel item;
  int quantity;

  CartItemModel({required this.item, this.quantity = 1});

  double get total => item.price * quantity;
}

class CartItem {
  const CartItem({
    required this.id,
    required this.dish,
    required this.quantity,
    this.extras = const <CartExtra>[],
  });

  final String id;
  final Dish dish;
  final int quantity;
  final List<CartExtra> extras;

  int get extrasTotal =>
      extras.fold(0, (int total, CartExtra extra) => total + extra.price);

  int get lineTotal => (dish.price + extrasTotal) * quantity;
}

class CartExtra {
  const CartExtra({required this.id, required this.name, required this.price});

  final String id;
  final String name;
  final int price;
}
