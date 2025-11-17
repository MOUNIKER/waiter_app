import 'package:equatable/equatable.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/entities/item.dart';

abstract class MenuState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final List<Category> categories;
  final List<Item> items;
  final String selectedCategoryId;

  MenuLoaded({required this.categories, required this.items, required this.selectedCategoryId});

  @override
  List<Object?> get props => [categories, items, selectedCategoryId];
}

class MenuError extends MenuState {
  final String message;
  MenuError(this.message);
  @override
  List<Object?> get props => [message];
}
