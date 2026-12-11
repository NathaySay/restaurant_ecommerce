import 'menu_item.dart';
import 'dish.dart';

class CartItemModel {
  final MenuItemModel item;
  int quantity;

  CartItemModel({required this.item, this.quantity = 1});

  double get total => item.price * quantity;
}

class CartItem {
  const CartItem({required this.dish, required this.quantity});

  final Dish dish;
  final int quantity;

  int get lineTotal => dish.price * quantity;
}
