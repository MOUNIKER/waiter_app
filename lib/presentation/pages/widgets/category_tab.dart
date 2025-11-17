import 'package:flutter/material.dart';
// import '../../domain/entities/category.dart';
import 'package:waiter_app/domain/entities/category.dart';


class CategoryTab extends StatelessWidget {
  final Category category;
  final bool selected;
  const CategoryTab({super.key, required this.category, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.deepOrange.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? Colors.deepOrange : Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset(category.image, width: 48, height: 48, fit: BoxFit.contain)),
          const SizedBox(height: 6),
          Text(category.title, style: TextStyle(fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
