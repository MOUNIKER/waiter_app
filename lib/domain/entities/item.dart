import 'package:equatable/equatable.dart';

class Item extends Equatable {
  final String id;
  final String categoryId;
  final String title;
  final String description;
  final double price;
  final String image;

  const Item({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });

  @override
  List<Object?> get props => [id, categoryId, title, description, price, image];
}
