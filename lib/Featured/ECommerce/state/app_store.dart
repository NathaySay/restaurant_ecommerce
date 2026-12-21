import 'package:balancika_demo/Featured/ECommerce/data/menu_data.dart';
import 'package:balancika_demo/Featured/ECommerce/models/cart_item.dart';
import 'package:balancika_demo/Featured/ECommerce/models/dish.dart';
import 'package:balancika_demo/Featured/ECommerce/models/order.dart';
import 'package:balancika_demo/Featured/ECommerce/models/user_profile.dart';
import 'package:flutter/foundation.dart';

class AppStore extends ChangeNotifier {
  AppStore({List<Order> seedOrders = const <Order>[]})
    : _orders = List<Order>.of(seedOrders),
      _favorites = <String>{'sate-ayam', 'kopi-susu'};

  final Map<String, CartItem> _cartLines = <String, CartItem>{};
  final Map<String, Dish> _dishesById = <String, Dish>{...menuById};
  final Set<String> _favorites;
  final List<Order> _orders;
  int _selectedTab = 0;
  DeliveryMode _mode = DeliveryMode.delivery;
  int _nextOrderNumber = 1031;
  int _nextCartLineId = 1;

  UserProfile _userProfile = const UserProfile(
    name: 'Balancika Demo',
    username: 'balancika_demo',
    email: 'sample@mail.com',
    phone: '+855 12 345 678',
    bio: 'Food enthusiast & regular diner.',
    membership: 'GOLD MEMBER',
  );

  UserProfile get userProfile => _userProfile;
  List<Order> get orders => List<Order>.unmodifiable(_orders);
  Set<String> get favorites => Set<String>.unmodifiable(_favorites);
  int get selectedTab => _selectedTab;
  DeliveryMode get mode => _mode;

  void updateProfile({
    required String name,
    required String username,
    required String email,
    required String phone,
    required String bio,
  }) {
    _userProfile = _userProfile.copyWith(
      name: name.trim(),
      username: username.trim(),
      email: email.trim(),
      phone: phone.trim(),
      bio: bio.trim(),
    );
    notifyListeners();
  }

  Dish? dishById(String id) => _dishesById[id];

  void registerMenuDishes(Iterable<Dish> dishes) {
    for (final Dish dish in dishes) {
      _dishesById[dish.id] = dish;
    }
    notifyListeners();
  }

  List<CartItem> get cartItems => <CartItem>[..._cartLines.values];

  bool get cartIsEmpty => _cartLines.isEmpty;
  int get cartCount => _cartLines.values.fold(
    0,
    (int sum, CartItem item) => sum + item.quantity,
  );
  int get subtotal =>
      cartItems.fold(0, (int sum, CartItem item) => sum + item.lineTotal);

  int get deliveryFee {
    if (_mode == DeliveryMode.pickup) return 0;
    if (subtotal == 0) return 0;
    return subtotal >= RestaurantInfo.freeDeliveryThreshold
        ? 0
        : RestaurantInfo.deliveryFee;
  }

  int get total => subtotal + deliveryFee;

  int quantityOf(String dishId) => _cartLines.values
      .where((CartItem item) => item.dish.id == dishId)
      .fold(0, (int total, CartItem item) => total + item.quantity);

  bool isFavorite(String dishId) => _favorites.contains(dishId);

  void selectTab(int index) {
    if (index == _selectedTab) return;
    _selectedTab = index;
    notifyListeners();
  }

  void addToCart(
    Dish dish, {
    int quantity = 1,
    List<CartExtra> extras = const <CartExtra>[],
  }) {
    if (quantity <= 0) return;
    _dishesById[dish.id] = dish;
    final List<CartExtra> selectedExtras = List<CartExtra>.unmodifiable(extras);
    CartItem? existingLine;
    for (final CartItem line in _cartLines.values) {
      if (line.dish.id == dish.id && _sameExtras(line.extras, selectedExtras)) {
        existingLine = line;
        break;
      }
    }

    if (existingLine != null) {
      _cartLines[existingLine.id] = CartItem(
        id: existingLine.id,
        dish: dish,
        quantity: existingLine.quantity + quantity,
        extras: selectedExtras,
      );
    } else {
      final String lineId = 'cart-${_nextCartLineId++}';
      _cartLines[lineId] = CartItem(
        id: lineId,
        dish: dish,
        quantity: quantity,
        extras: selectedExtras,
      );
    }
    notifyListeners();
  }

  bool _sameExtras(List<CartExtra> left, List<CartExtra> right) {
    if (left.length != right.length) return false;
    for (int index = 0; index < left.length; index++) {
      if (left[index].id != right[index].id) return false;
    }
    return true;
  }

  void increment(String cartItemId) {
    final CartItem? item = _cartLines[cartItemId];
    if (item == null) return;
    _cartLines[cartItemId] = CartItem(
      id: item.id,
      dish: item.dish,
      quantity: item.quantity + 1,
      extras: item.extras,
    );
    notifyListeners();
  }

  void decrement(String cartItemId) {
    final CartItem? item = _cartLines[cartItemId];
    if (item == null) return;
    if (item.quantity <= 1) {
      _cartLines.remove(cartItemId);
    } else {
      _cartLines[cartItemId] = CartItem(
        id: item.id,
        dish: item.dish,
        quantity: item.quantity - 1,
        extras: item.extras,
      );
    }
    notifyListeners();
  }

  void removeFromCart(String cartItemId) {
    if (_cartLines.remove(cartItemId) != null) {
      notifyListeners();
    }
  }

  void clearCart() {
    if (_cartLines.isEmpty) return;
    _cartLines.clear();
    notifyListeners();
  }

  void toggleFavorite(String dishId) {
    if (!_favorites.add(dishId)) {
      _favorites.remove(dishId);
    }
    notifyListeners();
  }

  void setMode(DeliveryMode mode) {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }

  Order placeOrder() {
    final List<CartItem> items = cartItems;
    final int orderSubtotal = subtotal;
    final int orderDeliveryFee = deliveryFee;
    final DeliveryMode orderMode = _mode;

    final Order order = Order(
      id: 'BD-${_nextOrderNumber++}',
      placedAt: DateTime.now(),
      lines: <OrderLine>[
        for (final CartItem item in items)
          OrderLine(
            name: item.dish.name,
            quantity: item.quantity,
            price: item.dish.price,
            extras: item.extras,
          ),
      ],
      mode: orderMode,
      status: OrderStatus.preparing,
      subtotal: orderSubtotal,
      deliveryFee: orderDeliveryFee,
    );

    _orders.insert(0, order);
    _cartLines.clear();
    notifyListeners();
    return order;
  }
}
