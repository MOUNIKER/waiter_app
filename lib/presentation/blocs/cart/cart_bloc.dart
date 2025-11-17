import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../domain/usecases/place_order.dart' as pc;
// import '../../../../../lib.dart' as L; 

import '../../../domain/entities/order.dart' as oe;

class CartBloc extends Bloc<CartEvent, CartState> {
  final pc.PlaceOrder placeOrderUsecase;
  CartBloc({required this.placeOrderUsecase}) : super(CartEmpty()) {
    final List<CartItem> cart = [];

    void emitUpdated(Emitter<CartState> emitter) {
      final total = cart.fold<double>(0.0, (p, e) => p + e.item.price * e.quantity);
      if (cart.isEmpty) {
        emitter(CartEmpty());
      } else {
        emitter(CartUpdated(items: List.from(cart), total: total));
      }
    }

    on<AddItemToCart>((event, emit) {
      final idx = cart.indexWhere((c) => c.item.id == event.item.id);
      if (idx >= 0) {
        cart[idx].quantity += 1;
      } else {
        cart.add(CartItem(item: event.item, quantity: 1));
      }
      emitUpdated(emit);
    });

    on<RemoveItemFromCart>((event, emit) {
      cart.removeWhere((c) => c.item.id == event.itemId);
      emitUpdated(emit);
    });

    on<ChangeItemQuantity>((event, emit) {
      final idx = cart.indexWhere((c) => c.item.id == event.itemId);
      if (idx >= 0) {
        cart[idx].quantity = event.quantity;
        if (cart[idx].quantity <= 0) cart.removeAt(idx);
      }
      emitUpdated(emit);
    });

    on<PlaceOrderEvent>((event, emit) async {
      if (cart.isEmpty) return;
      emit(OrderPlacing());
      try {
        final items = cart
            .map((c) => oe.OrderItemEntity(itemId: c.item.id, title: c.item.title, price: c.item.price, quantity: c.quantity))
            .toList();
        await placeOrderUsecase(items);
        cart.clear();
        emit(OrderPlaced());
        emitUpdated(emit);
      } catch (e) {
        // keep existing cart and emit updated
        emitUpdated(emit);
      }
    });
  }
}
