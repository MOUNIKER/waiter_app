import '../../domain/entities/item.dart';

class ItemModel extends Item {
  const ItemModel({required String id, required String categoryId, required String title, required String description, required double price, required String image})
      : super(id: id, categoryId: categoryId, title: title, description: description, price: price, image: image);

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'],
      categoryId: json['categoryId'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'categoryId': categoryId, 'title': title, 'description': description, 'price': price, 'image': image};
}
