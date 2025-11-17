import '../entities/category.dart';
import '../entities/item.dart';
import '../entities/order.dart';

abstract class MenuRepository {
  Future<List<Category>> getCategories();
  Future<List<Item>> getItems();
  Future<void> saveOrder(OrderEntity order);
  Future<List<OrderEntity>> getOrders();
}
