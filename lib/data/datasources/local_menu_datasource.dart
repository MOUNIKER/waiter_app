import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/category_model.dart';
import '../models/item_model.dart';

abstract class LocalMenuDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<ItemModel>> getItems();
}

class LocalMenuDataSourceImpl implements LocalMenuDataSource {
  final String path = 'assets/data/menu.json';

  @override
  Future<List<CategoryModel>> getCategories() async {
    final jsonString = await rootBundle.loadString(path);
    final map = json.decode(jsonString);
    final categories = (map['categories'] as List).map((e) => CategoryModel.fromJson(e)).toList();
    return categories;
  }

  @override
  Future<List<ItemModel>> getItems() async {
    final jsonString = await rootBundle.loadString(path);
    final map = json.decode(jsonString);
    final items = (map['items'] as List).map((e) => ItemModel.fromJson(e)).toList();
    return items;
  }
}
