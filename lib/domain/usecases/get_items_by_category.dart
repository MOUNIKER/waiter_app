import '../entities/item.dart';
import '../repositories/menu_repository.dart';

class GetItemsByCategory {
  final MenuRepository repository;
  GetItemsByCategory(this.repository);

  Future<List<Item>> call(String categoryId) async {
    final items = await repository.getItems();
    return items.where((i) => i.categoryId == categoryId).toList();
  }
}
