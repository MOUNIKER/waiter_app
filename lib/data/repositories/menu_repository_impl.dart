import 'package:hive/hive.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/item.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/menu_repository.dart';
import '../datasources/local_menu_datasource.dart';
import '../models/order_model.dart' as om;

class MenuRepositoryImpl implements MenuRepository {
  final LocalMenuDataSource localDataSource;
  MenuRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Category>> getCategories() async {
    final models = await localDataSource.getCategories();
    return models.map((m) => Category(id: m.id, title: m.title, image: m.image)).toList();
  }

  @override
  Future<List<Item>> getItems() async {
    final models = await localDataSource.getItems();
    return models
        .map((m) => Item(id: m.id, categoryId: m.categoryId, title: m.title, description: m.description, price: m.price, image: m.image))
        .toList();
  }

  @override
  Future<void> saveOrder(OrderEntity order) async {
    final box = await _ordersBox();
    final om.OrderModel model = om.OrderModel(
      id: order.id,
      timestamp: order.timestamp,
      total: order.total,
      items: order.items
          .map((it) => om.OrderItemModel(itemId: it.itemId, title: it.title, price: it.price, quantity: it.quantity))
          .toList(),
    );
    await box.put(model.id, model);
  }

  Future<Box<om.OrderModel>> _ordersBox() async {
    return await Future.value(Hive.box<om.OrderModel>('orders'));
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    final box = await _ordersBox();
    final list = box.values.toList();
    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return list
        .map((m) => OrderEntity(
            id: m.id,
            timestamp: m.timestamp,
            total: m.total,
            items: m.items
                .map((it) => OrderItemEntity(itemId: it.itemId, title: it.title, price: it.price, quantity: it.quantity))
                .toList()))
        .toList();
  }
}
