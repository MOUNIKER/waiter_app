import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_history_event.dart';
import 'order_history_state.dart';
import '../../../data/models/order_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class OrderHistoryBloc extends Bloc<OrderHistoryEvent, OrderHistoryState> {
  OrderHistoryBloc() : super(OrderHistoryInitial()) {
    on<LoadOrderHistory>((event, emit) async {
      emit(OrderHistoryLoading());
      try {
        final box = Hive.box<OrderModel>('orders');
        final orders = box.values.toList().reversed.toList();
        emit(OrderHistoryLoaded(orders: orders));
      } catch (e) {
        emit(OrderHistoryError(e.toString()));
      }
    });
  }
}
