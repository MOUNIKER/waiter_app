import 'package:equatable/equatable.dart';

abstract class MenuEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMenu extends MenuEvent {}

class SelectCategory extends MenuEvent {
  final String categoryId;
  SelectCategory(this.categoryId);
  @override
  List<Object?> get props => [categoryId];
}
