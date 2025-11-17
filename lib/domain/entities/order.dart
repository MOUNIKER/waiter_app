import 'package:equatable/equatable.dart';

class OrderItemEntity extends Equatable {
  final String itemId;
  final String title;
  final double price;
  final int quantity;

  const OrderItemEntity({required this.itemId, required this.title, required this.price, required this.quantity});

  @override
  List<Object?> get props => [itemId, title, price, quantity];
}

class OrderEntity extends Equatable {
  final String id;
  final DateTime timestamp;
  final List<OrderItemEntity> items;
  final double total;

  const OrderEntity({required this.id, required this.timestamp, required this.items, required this.total});

  @override
  List<Object?> get props => [id, timestamp, items, total];
}
