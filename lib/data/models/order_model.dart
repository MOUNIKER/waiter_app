import 'package:hive/hive.dart';
part 'order_model.g.dart';

@HiveType(typeId: 0)
class OrderModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime timestamp;

  @HiveField(2)
  final List<OrderItemModel> items;

  @HiveField(3)
  final double total;

  OrderModel({required this.id, required this.timestamp, required this.items, required this.total});
}

@HiveType(typeId: 1)
class OrderItemModel {
  @HiveField(0)
  final String itemId;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final int quantity;

  OrderItemModel({required this.itemId, required this.title, required this.price, required this.quantity});
}
