import 'package:equatable/equatable.dart';
import '../../../domain/entities/item.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddItemToCart extends CartEvent {
  final Item item;
  AddItemToCart(this.item);
  @override
  List<Object?> get props => [item];
}

class RemoveItemFromCart extends CartEvent {
  final String itemId;
  RemoveItemFromCart(this.itemId);
  @override
  List<Object?> get props => [itemId];
}

class ChangeItemQuantity extends CartEvent {
  final String itemId;
  final int quantity;
  ChangeItemQuantity(this.itemId, this.quantity);
  @override
  List<Object?> get props => [itemId, quantity];
}

class PlaceOrderEvent extends CartEvent {}
