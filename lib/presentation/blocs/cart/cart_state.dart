import 'package:equatable/equatable.dart';
import '../../../domain/entities/item.dart';

class CartItem {
  final Item item;
  int quantity;
  CartItem({required this.item, required this.quantity});
}

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartEmpty extends CartState {}

class CartUpdated extends CartState {
  final List<CartItem> items;
  final double total;

  CartUpdated({required this.items, required this.total});

  @override
  List<Object?> get props => [items, total];
}

class OrderPlacing extends CartState {}

class OrderPlaced extends CartState {}
