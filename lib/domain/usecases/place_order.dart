import 'package:uuid/uuid.dart';
import '../entities/order.dart';
import '../repositories/menu_repository.dart';

class PlaceOrder {
  final MenuRepository repository;
  PlaceOrder(this.repository);

  Future<void> call(List<OrderItemEntity> items) async {
    final id = const Uuid().v4();
    final total = items.fold<double>(0.0, (prev, e) => prev + e.price * e.quantity);
    final order = OrderEntity(id: id, timestamp: DateTime.now(), items: items, total: total);
    await repository.saveOrder(order);
  }
}
