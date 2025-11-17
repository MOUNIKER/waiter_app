import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'data/models/order_model.dart';
import 'data/datasources/local_menu_datasource.dart';
import 'data/repositories/menu_repository_impl.dart';
import 'domain/repositories/menu_repository.dart';
import 'domain/usecases/get_categories.dart';
import 'domain/usecases/get_items_by_category.dart';
import 'domain/usecases/place_order.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Hive adapters
  // Hive.registerAdapter(OrderModelAdapter());
  // Hive.registerAdapter(OrderItemModelAdapter());
  await Hive.openBox<OrderModel>('orders');

  // Data sources
  sl.registerLazySingleton<LocalMenuDataSource>(() => LocalMenuDataSourceImpl());

  // Repositories
  sl.registerLazySingleton<MenuRepository>(() => MenuRepositoryImpl(localDataSource: sl()));

  // Usecases
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => GetItemsByCategory(sl()));
  sl.registerLazySingleton(() => PlaceOrder(sl()));
}
