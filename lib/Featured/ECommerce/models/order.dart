import 'cart_item.dart';

import 'package:balancika_demo/Featured/ECommerce/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

enum OrderStatus { pending, preparing, delivered, cancelled, completed }

extension OrderStatusPresentation on OrderStatus {
  String get label => switch (this) {
    OrderStatus.pending => 'Pending',
    OrderStatus.preparing => 'Preparing',
    OrderStatus.delivered => 'Delivered',
    OrderStatus.cancelled => 'Cancelled',
    OrderStatus.completed => 'Completed',
  };

  Color get background => switch (this) {
    OrderStatus.pending => const Color(0xFFFFF0D7),
    OrderStatus.preparing => const Color(0xFFE6F0FF),
    OrderStatus.delivered || OrderStatus.completed => const Color(0xFFE6F4E8),
    OrderStatus.cancelled => const Color(0xFFFCE8E6),
  };

  Color get foreground => switch (this) {
    OrderStatus.pending => AppColors.coffee,
    OrderStatus.preparing => const Color(0xFF2455A4),
    OrderStatus.delivered || OrderStatus.completed => AppColors.leaf,
    OrderStatus.cancelled => const Color(0xFFB3261E),
  };
}

enum DeliveryMode { delivery, pickup }

extension DeliveryModePresentation on DeliveryMode {
  String get label => switch (this) {
    DeliveryMode.delivery => 'Delivery',
    DeliveryMode.pickup => 'Pickup',
  };

  IconData get icon => switch (this) {
    DeliveryMode.delivery => Icons.delivery_dining,
    DeliveryMode.pickup => Icons.storefront,
  };
}

class OrderLine {
  const OrderLine({
    required this.name,
    required this.quantity,
    required this.price,
    this.extras = const <CartExtra>[],
  });

  final String name;
  final int quantity;
  final int price;
  final List<CartExtra> extras;

  int get extrasTotal =>
      extras.fold<int>(0, (int sum, CartExtra extra) => sum + extra.price);

  int get total => (price + extrasTotal) * quantity;
}

class Order {
  const Order({
    required this.id,
    required this.placedAt,
    required this.lines,
    required this.mode,
    required this.status,
    required this.subtotal,
    required this.deliveryFee,
  });

  final String id;
  final DateTime placedAt;
  final List<OrderLine> lines;
  final DeliveryMode mode;
  final OrderStatus status;
  final int subtotal;
  final int deliveryFee;

  int get total => subtotal + deliveryFee;
}

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;
  final String? deliveryAddress;
  final String? contactPhone;
  final String? orderType;
  final String? scheduledFor;
  final String? notes;
  final String? paymentMethod;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.deliveryAddress,
    this.contactPhone,
    this.orderType,
    this.scheduledFor,
    this.notes,
    this.paymentMethod,
  });
}
