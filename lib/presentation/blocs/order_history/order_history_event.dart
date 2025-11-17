// TODO Implement this library.
import 'package:equatable/equatable.dart';

abstract class OrderHistoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadOrderHistory extends OrderHistoryEvent {}
